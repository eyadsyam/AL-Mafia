begin;

-- Purchases and Play reversals lock the wallet before writing the ledger.
-- Wait for those transactions so the backfill sees every committed old-price
-- purchase and its revocation status before the new price takes effect.
lock table public.wallet_accounts in exclusive mode;

do $$
declare kind_check text;
begin
  select pg_get_expr(conbin, conrelid) into strict kind_check
    from pg_constraint where conrelid = 'public.wallet_ledger'::regclass
      and conname = 'wallet_ledger_kind_check';
  if position('''price_drop_2026_12''' in kind_check) = 0 then
    alter table public.wallet_ledger drop constraint wallet_ledger_kind_check;
    execute format('alter table public.wallet_ledger add constraint wallet_ledger_kind_check '
      'check ((%s) or kind = %L)', kind_check, 'price_drop_2026_12');
  end if;
end $$;

alter table public.push_outbox drop constraint push_outbox_kind_check;
alter table public.push_outbox add constraint push_outbox_kind_check
  check (kind in ('room_start','night','daily','thursday','comeback','app_update','rooms_gathering',
                  'queue_ready','queue_expired','play_night','role_price_drop',
                  'owner_order','owner_claimed','owner_play','owner_report','owner_tester','owner_feedback'));

-- Claim the one-off wallet notice with the other non-reminder pushes.
create or replace function public.push_outbox_claim(p_limit integer default 100)
returns jsonb language plpgsql security definer set search_path to 'public','pg_temp' as $function$
declare
  enabled boolean := coalesce((select push_invites_enabled from public.economy_config limit 1),false);
  out jsonb;
begin
  update public.push_outbox
     set status='pending', claimed_at=null
   where status='processing'
     and claimed_at < now()-interval '2 minutes'
     and expires_at >= now();
  with picked as (
    -- One gentle kind per player per batch: the rest wait for the next drain,
    -- where the 20-hour rule below sees what was just sent.
    select id from public.push_outbox where status='pending' and id in (
        select w.id from (select id, kind,
            row_number() over (partition by user_id order by id) rn
          from public.push_outbox
         where status='pending' and kind in ('daily','thursday','comeback')) w
         where w.rn=1
        union all
        select id from public.push_outbox
         where status='pending' and kind in ('room_start','rooms_gathering','night','app_update',
           'queue_ready','queue_expired','play_night','role_price_drop',
           'owner_order','owner_claimed','owner_play','owner_report','owner_tester','owner_feedback'))
     order by id limit greatest(1,least(p_limit,500)) for update skip locked
  ), upd as (
    update public.push_outbox o set claimed_at=now(),
      status = case
        when not enabled and left(o.kind, 6) <> 'owner_' then 'skipped'
        when o.expires_at < now() then 'skipped'
        when o.kind in ('daily','thursday','comeback') and exists (
          select 1 from public.push_outbox x
           where x.user_id=o.user_id and x.id<>o.id and x.status='sent'
             and x.kind in ('daily','thursday','comeback')
             and x.claimed_at > now()-interval '20 hours') then 'skipped'
        else 'processing' end
    from picked where o.id=picked.id
    returning o.id, o.user_id, o.kind, o.payload, o.status
  )
  -- An update notice goes only to the player's Android devices still behind it.
  select coalesce(jsonb_agg(jsonb_build_object(
      'id',u.id,'kind',u.kind,'payload',u.payload,
      'tokens',(select coalesce(jsonb_agg(jsonb_build_object('token',t.token,'platform',t.platform,'build',t.app_build)
                  order by t.updated_at desc),'[]'::jsonb)
                  from public.push_tokens t where t.user_id=u.user_id
                   and (u.kind<>'app_update' or (t.platform='android'
                     and (t.app_build is null
                          or t.app_build < coalesce((u.payload->>'build')::int,0))))))),'[]'::jsonb)
    into out from upd u where u.status='processing';
  return out;
end $function$;

-- Keep the same backfill callable by the migration owner for replay testing.
create or replace function private.apply_role_price_3000()
returns void language plpgsql set search_path = pg_catalog, pg_temp as $$
begin
  lock table public.wallet_accounts in exclusive mode;

  update public.reward_catalog set coin_price = 3000
    where kind = 'role' and coin_price <> 3000;

  with purchases as materialized (
    select spend.id, spend.user_id, -(spend.amount + 3000) as refund
      from public.wallet_ledger spend
      join public.reward_catalog item on item.code = spend.item_code and item.kind = 'role'
      join auth.users buyer on buyer.id = spend.user_id
     where spend.kind = 'catalog_spend' and spend.amount < -3000
       and not exists (
         select 1 from public.play_refund_revocations revoked where revoked.ledger_id = spend.id
       )
       and not exists (
         select 1 from public.wallet_ledger refunded
          where refunded.user_id = spend.user_id and refunded.item_code = spend.item_code
            and refunded.kind = 'catalog_refund' and refunded.created_at >= spend.created_at
       )
  ), attempts as materialized (
    -- credit_earned inserts through wallet_keyed_once before changing balance.
    select user_id, refund,
           public.credit_earned(user_id, 'price_drop_2026_12', refund, null, id::text) as credited
      from purchases
  ), recipients as (
    select user_id, sum(refund) as coins from attempts where credited group by user_id
  ), queued as (
    -- Queue even without a registered device. The existing sweep and sender
    -- respect the player push switch and deliver the fixed copy for this kind.
    insert into public.push_outbox(user_id, kind, dedupe_key, expires_at)
      select user_id, 'role_price_drop', 'role_price_drop:' || user_id, now() + interval '1 day'
        from recipients
      on conflict (dedupe_key) do nothing
  ), totals as (
    select count(*) as users, coalesce(sum(coins), 0)::bigint as coins from recipients
  )
  insert into public.product_metric_daily(day, event, prop, total)
    select public.economy_today(), 'economy', metric.prop, metric.total
      from totals cross join lateral (values
        ('price_drop_refund_users', totals.users),
        ('price_drop_refund_coins', totals.coins)
      ) as metric(prop, total)
    on conflict (day, event, prop) do update
      set total = public.product_metric_daily.total + excluded.total
      where excluded.total > 0;
end $$;

revoke all on function private.apply_role_price_3000() from public, anon, authenticated, service_role;
select private.apply_role_price_3000();

commit;
