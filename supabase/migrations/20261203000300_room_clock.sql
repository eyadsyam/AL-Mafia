-- Supply the exact phase epoch to the scheduler. The commit functions compare
-- it with the live phase so a phone can still win the race.
create index if not exists room_state_clock_deadline
  on public.room_state (phase_ends_at, room_id)
  where phase_ends_at is not null and phase <> 'result';

-- Keep this SQL function inlineable so the existence check can stop at the
-- first match using the same deadline index as the ordered batch.
create function private.room_clock_candidates(p_grace_seconds integer)
returns table (
  room_id uuid, host_id uuid, status text, match_seed bigint, settings jsonb,
  phase text, phase_number integer, phase_ends_at timestamptz
) language sql stable as $$
  select s.room_id, r.host_id, r.status, r.match_seed, r.settings,
         s.phase, s.phase_number, s.phase_ends_at
    from public.room_state s
    join public.rooms r on r.id = s.room_id
   where s.phase <> 'result'
     and s.phase_ends_at < pg_catalog.now() - pg_catalog.make_interval(secs => p_grace_seconds)
     and (r.status = 'playing'
          or (r.status = 'finished' and s.phase in ('morning', 'verdict')
              and s.public_data->>'outcome' in ('mafia', 'town')))
$$;
revoke all on function private.room_clock_candidates(integer) from public, anon, authenticated;
grant execute on function private.room_clock_candidates(integer) to service_role;

create function public.room_clock_due(p_grace_seconds integer)
returns table (
  room_id uuid, host_id uuid, status text, match_seed bigint, settings jsonb,
  phase text, phase_number integer, phase_ends_at timestamptz
) language sql stable set search_path = public, pg_temp as $$
  select *
    from private.room_clock_candidates(p_grace_seconds) c
   order by c.phase_ends_at, c.room_id
   limit 50
$$;
revoke all on function public.room_clock_due(integer) from public, anon, authenticated;
grant execute on function public.room_clock_due(integer) to service_role;

create function public.room_clock_has_due(p_grace_seconds integer)
returns boolean language sql stable set search_path = public, pg_temp as $$
  select exists (select 1 from private.room_clock_candidates(p_grace_seconds))
$$;
revoke all on function public.room_clock_has_due(integer) from public, anon, authenticated;
grant execute on function public.room_clock_has_due(integer) to service_role;

-- Attribute the successful phase commit, including a revote or the next
-- opening speaker, in the same transaction as the state write.
create function public.count_room_clock_advance() returns trigger
language plpgsql set search_path = public, pg_temp as $$
begin
  if (nullif(current_setting('request.jwt.claims', true), '')::jsonb->>'role') = 'service_role'
     and (nullif(current_setting('request.headers', true), '')::jsonb->>'x-room-clock') = '1' then
    insert into public.product_metric_daily(day, event, prop, total)
      values ((now() at time zone 'utc')::date, 'online_match', 'clock_advance', 1)
      on conflict (day, event, prop) do update
        set total = public.product_metric_daily.total + 1;
  end if;
  return null;
end;
$$;
revoke all on function public.count_room_clock_advance() from public, anon, authenticated;

create trigger room_state_count_clock_advance
  after update of phase, phase_number, phase_ends_at on public.room_state
  for each row
  when (old.phase is distinct from new.phase or old.phase_number is distinct from new.phase_number
        or old.phase_ends_at is distinct from new.phase_ends_at)
  execute function public.count_room_clock_advance();

do $$
begin
  if exists (select 1 from pg_extension where extname = 'pg_cron')
     and exists (select 1 from pg_extension where extname = 'pg_net') then
    perform cron.schedule('room-clock', '5 seconds', $cron$
      -- Keep the grace in sync with GRACE_SECONDS in room_clock/index.ts.
      select net.http_post(
        url := 'https://hezjbrnveajypfqmjfnh.supabase.co/functions/v1/room_clock',
        headers := jsonb_build_object('x-sync-secret',
          (select decrypted_secret from vault.decrypted_secrets where name = 'play_sync_secret')),
        timeout_milliseconds := 20000
      ) where public.room_clock_has_due(6);
    $cron$);
  end if;
end $$;
