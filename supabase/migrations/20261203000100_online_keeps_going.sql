-- Online keeps going (2026-12-03).
--
-- Measured on production: from 2026-11-16 to 2026-12-03 not one online match
-- finished. On 2026-11-28 two matches started and both died in the middle:
--   * 17:21 — six players; the vote at 17:25:30 put someone out, and at
--     17:25:58 every seat left inside three seconds: the host left, and the
--     host leaving closed the room for everybody (20261030006400/6900).
--   * 17:35 — the host's phone went quiet after the night opened. Nobody may
--     take over (migrate_host only answered who the host already was), the
--     host opens every phase, so the match stood still until it was archived.
--
-- A dropped phone must never cost the other players their game. Back to the
-- rule `close_room` was written for: leaving is leaving, closing is the
-- host's «اقفل الأوضة», on purpose, behind a confirmation.
--
--   * The host leaving (on purpose or silent past 90 s) hands the room to the
--     next connected seat — in the lobby and in a match. Nothing closes.
--   * A host silent 30 s in a match is replaced by the server every five
--     seconds (age_presence), not only when a client asks.
--   * A lobby seat waits 5 minutes for its player (was 90 s): sharing the
--     invite puts the app in the background.
--   * `claim_host` works again: the heir is the lowest connected seat.
--   * Every online match is counted: started, finished (a result), closed
--     (by its host), abandoned (archived with nobody left).
--
-- Additive and reversible: three functions replaced, one helper and one
-- trigger added. Older clients already follow a host change (isHost is read
-- from the room), and already claim the host when it goes quiet.

-- The next host: the lowest connected, live seat; else, in a lobby, the
-- lowest seat still there.
create or replace function public.room_heir(p_room uuid, p_except uuid)
returns uuid language sql stable security definer set search_path = public, pg_temp as $$
  select p.user_id from public.room_players p
   where p.room_id = p_room and p.user_id is distinct from p_except and not p.kicked
     and p.status is distinct from 'left'
   order by (p.status = 'connected' and p.connected) desc, p.alive desc, p.seat
   limit 1
$$;
revoke all on function public.room_heir(uuid, uuid) from public, anon, authenticated;
grant execute on function public.room_heir(uuid, uuid) to service_role;

create or replace function public.handover_departed_host() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
declare
  target_room uuid := old.room_id;
  owner_id uuid;
  room_status text;
  heir uuid;
begin
  if tg_op = 'UPDATE' and new.status <> 'left' then return null; end if;
  select host_id, status into owner_id, room_status from public.rooms
    where id = target_room for update;
  if not found or room_status = 'finished' then return null; end if;
  -- An empty lobby is no lobby.
  if tg_op = 'DELETE' and room_status = 'lobby' and not exists
      (select 1 from public.room_players where room_id = target_room and not kicked) then
    delete from public.rooms where id = target_room;
    return null;
  end if;
  if owner_id = old.user_id then
    heir := public.room_heir(target_room, old.user_id);
    -- Nobody left to hand it to: a match waits for the archive sweep, which
    -- ends a room nobody is in after five minutes.
    if heir is not null then
      update public.rooms set host_id = heir where id = target_room;
      insert into public.product_metric_daily(day, event, prop, total)
        values ((now() at time zone 'utc')::date, 'online_match', 'host_handover', 1)
        on conflict (day, event, prop) do update set total = public.product_metric_daily.total + 1;
    end if;
  end if;
  return null;
end;
$$;

create or replace function public.leave_room(p_room uuid, p_user uuid)
returns text language plpgsql security definer set search_path = public, pg_temp as $$
declare room_status text; left_seat int;
begin
  select status into room_status from public.rooms where id = p_room for update;
  if room_status is null then return 'ROOM_NOT_FOUND'; end if;
  if not exists (select 1 from public.room_players where room_id = p_room and user_id = p_user) then
    return 'NOT_A_MEMBER';
  end if;
  -- Mid-match (or on the result) leaving is a disconnection: the seat and the
  -- role stay, and the player can come back. The host is no different; the
  -- trigger hands the room on.
  if room_status <> 'lobby' then
    update public.room_players set connected = false, status = 'left', last_seen = now()
      where room_id = p_room and user_id = p_user;
    return 'disconnected';
  end if;
  select seat into left_seat from public.room_players where room_id = p_room and user_id = p_user;
  delete from public.room_players where room_id = p_room and user_id = p_user;
  update public.room_players set seat = -(seat - 1) - 1 where room_id = p_room and seat > left_seat;
  update public.room_players set seat = -seat - 1 where room_id = p_room and seat < 0;
  return 'left';
end;
$$;
revoke all on function public.leave_room(uuid, uuid) from public, anon, authenticated;
grant execute on function public.leave_room(uuid, uuid) to service_role;

-- `claim_host`: the room goes to the lowest connected seat once the host has
-- been silent `p_timeout`. Whoever asks, the server picks the heir.
create or replace function public.migrate_host(
  p_room uuid, p_claimant uuid, p_timeout interval default interval '30 seconds'
) returns uuid
language plpgsql security definer set search_path = public, pg_temp as $$
declare current_host uuid; host_live boolean; heir uuid;
begin
  select host_id into current_host from public.rooms
   where id = p_room and status <> 'finished' for update;
  if current_host is null then return null; end if;
  select (status <> 'left' and connected
          and public.heard_at(room_id, user_id, last_seen) > now() - p_timeout)
    into host_live
    from public.room_players where room_id = p_room and user_id = current_host and not kicked;
  if coalesce(host_live, false) then return current_host; end if;
  select user_id into heir from public.room_players
   where room_id = p_room and user_id <> current_host and not kicked
     and status = 'connected' and connected
     and public.heard_at(room_id, user_id, last_seen) > now() - p_timeout
   order by alive desc, seat limit 1;
  if heir is null then return current_host; end if;
  update public.rooms set host_id = heir where id = p_room;
  insert into public.product_metric_daily(day, event, prop, total)
    values ((now() at time zone 'utc')::date, 'online_match', 'host_handover', 1)
    on conflict (day, event, prop) do update set total = public.product_metric_daily.total + 1;
  return heir;
end;
$$;
revoke all on function public.migrate_host(uuid, uuid, interval) from public, anon, authenticated;
grant execute on function public.migrate_host(uuid, uuid, interval) to service_role;

-- The five-second presence clock. Same as 20261030006900 with two changes:
--   * a match's host silent 30 s is replaced first, so no phone has to be
--     awake for the room to find a new one;
--   * a lobby seat is given up after 5 minutes, not 90 s: the host sharing the
--     invite on WhatsApp, or a guest waiting with the screen off, keeps the
--     seat. A match still waits only 90 s for an absent seat.
create or replace function public.age_presence() returns integer
language plpgsql security definer set search_path = public, pg_temp as $$
declare changed integer; departed record; r record;
begin
  for r in
    select rm.id from public.rooms rm
      join public.room_players h on h.room_id = rm.id and h.user_id = rm.host_id
     where rm.status = 'playing'
       and (h.kicked or h.status <> 'connected' or not h.connected)
       and public.heard_at(h.room_id, h.user_id, h.last_seen) < now() - interval '30 seconds'
     for update of rm skip locked
  loop
    begin
      perform public.migrate_host(r.id, null);
    exception when others then
      raise warning 'host handover skipped: %', sqlerrm;
    end;
  end loop;

  update public.room_players p set status = 'away'
    from public.rooms r2
   where r2.id = p.room_id and r2.status <> 'finished'
     and p.status = 'connected'
     and public.heard_at(p.room_id, p.user_id, p.last_seen) < now() - interval '25 seconds';

  with gone as (
    update public.room_players p set status = 'left', connected = false
      from public.rooms r2
     where r2.id = p.room_id and r2.status <> 'finished'
       and p.status <> 'left'
       and public.heard_at(p.room_id, p.user_id, p.last_seen) < now() -
           case when r2.status = 'lobby' then interval '5 minutes' else interval '90 seconds' end
    returning p.room_id
  )
  select count(*) into changed from gone;

  for departed in
    select p.room_id, p.user_id from public.room_players p
      join public.rooms r2 on r2.id = p.room_id
     where r2.status = 'lobby' and p.status = 'left' and not p.kicked
  loop
    perform public.leave_room(departed.room_id, departed.user_id);
  end loop;

  for departed in
    select p.room_id, p.seat, r2.host_id from public.room_players p
      join public.rooms r2 on r2.id = p.room_id
      join public.room_state s on s.room_id = p.room_id
     where r2.status = 'playing' and p.status = 'left' and p.alive and not p.kicked
       and p.role is not null and p.user_id <> r2.host_id
       and s.public_data->>'outcome' is null
       and public.heard_at(p.room_id, p.user_id, p.last_seen) < now() - interval '90 seconds'
     order by p.room_id, p.seat
  loop
    begin
      perform public.strike_absent_member(departed.room_id, departed.host_id, departed.seat);
    exception when others then
      raise warning 'strike skipped for a seat: %', sqlerrm;
    end;
  end loop;

  return changed;
end;
$$;
revoke all on function public.age_presence() from public, anon, authenticated;
grant execute on function public.age_presence() to service_role;

-- Every online match counted, so a match dying in the middle is a number.
create or replace function public.count_online_match() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
declare what text;
begin
  if old.status = 'lobby' and new.status = 'playing' then
    what := 'started';
  elsif old.status = 'playing' and new.status = 'finished' then
    what := case
      when exists (select 1 from public.room_state s where s.room_id = new.id
                    and s.public_data ? 'outcome') then 'finished'
      when not exists (select 1 from public.room_players p where p.room_id = new.id
                    and p.connected and not p.kicked) then 'abandoned'
      else 'closed' end;
  else
    return null;
  end if;
  insert into public.product_metric_daily(day, event, prop, total)
    values ((now() at time zone 'utc')::date, 'online_match', what, 1)
    on conflict (day, event, prop) do update set total = public.product_metric_daily.total + 1;
  return null;
exception when others then
  return null;
end;
$$;
revoke all on function public.count_online_match() from public, anon, authenticated;

drop trigger if exists rooms_count_online_match on public.rooms;
create trigger rooms_count_online_match after update of status on public.rooms
  for each row when (old.status is distinct from new.status)
  execute function public.count_online_match();
