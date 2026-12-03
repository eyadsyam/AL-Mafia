alter table public.room_presence add column voluntary_leave_at timestamptz;

-- A deliberate exit remains distinct from a seat aged out by the server.
create or replace function public.leave_room(p_room uuid, p_user uuid)
returns text language plpgsql security definer set search_path = public, pg_temp as $$
declare room_status text; left_seat int;
begin
  select status into room_status from public.rooms where id = p_room for update;
  if room_status is null then return 'ROOM_NOT_FOUND'; end if;
  if not exists (select 1 from public.room_players where room_id = p_room and user_id = p_user) then
    return 'NOT_A_MEMBER';
  end if;
  if room_status <> 'lobby' then
    update public.room_players set connected = false, status = 'left', last_seen = now()
      where room_id = p_room and user_id = p_user;
    insert into public.room_presence(room_id, user_id, voluntary_leave_at)
      values (p_room, p_user, now())
      on conflict(room_id, user_id) do update set voluntary_leave_at=excluded.voluntary_leave_at;
    return 'disconnected';
  end if;
  select seat into left_seat from public.room_players where room_id = p_room and user_id = p_user;
  delete from public.room_players where room_id = p_room and user_id = p_user;
  update public.room_players set seat = -(seat - 1) - 1 where room_id = p_room and seat > left_seat;
  update public.room_players set seat = -seat - 1 where room_id = p_room and seat < 0;
  return 'left';
end $$;

-- age_presence marks a playing seat left after 90 seconds. The archive
-- clock must use the last beat itself, since players can reconnect and the
-- room clock can still advance the phase during the longer idle grace.
create or replace function public.archive_abandoned_rooms(
  p_idle interval default interval '5 minutes'
) returns integer
language plpgsql security definer set search_path = public, pg_temp as $$
declare archived integer;
begin
  with abandoned as (
    update public.rooms r set status = 'finished', ended_at = now()
     where r.status = 'playing'
       and not exists (
         select 1 from public.room_players p
          left join public.room_presence b using (room_id, user_id)
          where p.room_id = r.id and not p.kicked
            and (p.status <> 'left' or b.voluntary_leave_at is distinct from p.last_seen)
            and greatest(p.last_seen, b.heard_at) > now() - p_idle
       )
       -- Let the phase clock publish a decided result even after everyone
       -- has gone. Archiving would remove a reveal from the due-room query.
       and not exists (
         select 1 from public.room_state s where s.room_id = r.id
          and s.phase <> 'result' and s.phase_ends_at is not null
          and s.public_data->>'outcome' in ('town', 'mafia')
       )
    returning 1
  )
  select count(*) into archived from abandoned;
  return archived;
end $$;
