begin;

do $$
declare
  buyer uuid := gen_random_uuid();
  another_buyer uuid := gen_random_uuid();
  revoked_buyer uuid := gen_random_uuid();
  refunded_buyer uuid := gen_random_uuid();
  full_price_buyer uuid := gen_random_uuid();
  cheaper_buyer uuid := gen_random_uuid();
  silencer_purchase uuid;
  buyer_token text := gen_random_uuid()::text;
  unchanged_prices jsonb;
  previous_users bigint;
  previous_coins bigint;
  claimed jsonb;
begin
  assert (select count(*) from public.reward_catalog
    where code in ('role_silencer', 'role_elder', 'role_sniper')
      and kind = 'role' and coin_price = 3000) = 3, 'migration prices all three roles at 3000';
  select jsonb_object_agg(code, coin_price) into unchanged_prices
    from public.reward_catalog where kind <> 'role';
  select coalesce(max(total) filter (where prop = 'price_drop_refund_users'), 0),
         coalesce(max(total) filter (where prop = 'price_drop_refund_coins'), 0)
    into previous_users, previous_coins
    from public.product_metric_daily where day = public.economy_today() and event = 'economy';

  insert into auth.users(id) values (buyer), (another_buyer), (revoked_buyer),
    (refunded_buyer), (full_price_buyer), (cheaper_buyer);
  insert into public.push_tokens(token, user_id, platform, app_build)
    values (buyer_token, buyer, 'android', 23);
  perform public.credit_earned(id, 'operator_adjustment', 12000, null, 'role-price-fixture')
    from unnest(array[buyer, another_buyer, revoked_buyer, refunded_buyer,
                      full_price_buyer, cheaper_buyer]) as users(id);

  update public.reward_catalog set coin_price = 7000 where code = 'role_silencer';
  perform public.buy_reward_item(buyer, 'role_silencer');
  perform public.buy_reward_item(revoked_buyer, 'role_silencer');
  select id into strict silencer_purchase from public.wallet_ledger
    where user_id = buyer and kind = 'catalog_spend' and item_code = 'role_silencer';
  perform 1 from public.wallet_accounts where user_id = revoked_buyer for update;
  assert public.revoke_items_bought_since(revoked_buyer, now(), 7000, 'role-price-voided-pack') = 7000,
    'the refund revoker records the purchase';
  perform public.buy_reward_item(refunded_buyer, 'role_silencer');
  perform public.credit_earned(refunded_buyer, 'catalog_refund', 7000, null, null);
  update public.wallet_ledger set item_code = 'role_silencer'
    where user_id = refunded_buyer and kind = 'catalog_refund';

  update public.reward_catalog set coin_price = 5000 where code = 'role_elder';
  perform public.buy_reward_item(buyer, 'role_elder');
  perform public.buy_reward_item(another_buyer, 'role_elder');
  perform public.buy_reward_item(full_price_buyer, 'role_sniper');
  update public.reward_catalog set coin_price = 2500 where code = 'role_sniper';
  perform public.buy_reward_item(cheaper_buyer, 'role_sniper');

  perform private.apply_role_price_3000();
  perform private.apply_role_price_3000();

  assert not exists (select 1 from public.reward_catalog where kind = 'role' and coin_price <> 3000),
    'all role prices are 3000 after replay';
  assert (select jsonb_object_agg(code, coin_price) from public.reward_catalog where kind <> 'role')
    = unchanged_prices, 'other prices stay the same';
  assert (select count(*) = 1 and sum(amount) = 4000 from public.wallet_ledger
    where user_id = buyer and kind = 'price_drop_2026_12' and source_key = silencer_purchase::text),
    'a 7000 purchase receives one 4000 credit';
  assert (select count(*) = 2 and sum(amount) = 6000 from public.wallet_ledger
    where user_id = buyer and kind = 'price_drop_2026_12'),
    'two purchases by the same user are credited separately';
  assert (select balance from public.wallet_accounts where user_id = buyer) = 6000,
    'the credits are reflected in the wallet';
  assert (select balance from public.wallet_accounts where user_id = another_buyer) = 9000,
    'the second eligible buyer gets the difference';
  assert not exists (select 1 from public.wallet_ledger where kind = 'price_drop_2026_12'
    and user_id in (revoked_buyer, refunded_buyer, full_price_buyer, cheaper_buyer)),
    'a refunded, revoked, 3000, or cheaper purchase gets no credit';
  assert (select count(*) from public.push_outbox
    where user_id = buyer and kind = 'role_price_drop' and status = 'pending') = 1,
    'one pending push for a buyer with multiple credits';
  assert (select count(*) from public.push_outbox
    where user_id = another_buyer and kind = 'role_price_drop' and status = 'pending') = 1,
    'one pending push for the other credited buyer, even without a registered device';
  assert not exists (select 1 from public.push_outbox where kind = 'role_price_drop'
    and user_id in (revoked_buyer, refunded_buyer, full_price_buyer, cheaper_buyer)), 'no push without a credit';
  update public.economy_config set push_invites_enabled = true;
  claimed := public.push_outbox_claim(500);
  assert claimed @> jsonb_build_array(jsonb_build_object('kind', 'role_price_drop',
    'tokens', jsonb_build_array(jsonb_build_object('token', buyer_token, 'build', 23)))),
    'the existing sender can claim the push for a 1.7.0 device';
  assert (select total from public.product_metric_daily where day = public.economy_today()
    and event = 'economy' and prop = 'price_drop_refund_users') = previous_users + 2,
    'metrics count distinct credited users once';
  assert (select total from public.product_metric_daily where day = public.economy_today()
    and event = 'economy' and prop = 'price_drop_refund_coins') = previous_coins + 8000,
    'metrics count credited coins once';
  assert not has_function_privilege('authenticated', 'private.apply_role_price_3000()', 'execute'),
    'players cannot run the backfill';
end $$;

rollback;
