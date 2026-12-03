alter table public.operations_control
  add column four_player_enabled boolean not null default false;
-- Keep build reports beside the unpublished presence, away from Realtime and
-- all client-readable tables. A missing build always counts as legacy.
alter table public.room_presence add column client_build integer;

create function public.room_min_players(p_room uuid)
returns integer language sql stable set search_path = public, pg_temp as $$
  select case when
    (select four_player_enabled from public.operations_control where singleton)
    and exists (select 1 from public.room_players where room_id=p_room and not kicked)
    and not exists (
      select 1
      from public.room_players p
      left join public.room_presence b using (room_id, user_id)
      where p.room_id=p_room and not p.kicked and coalesce(b.client_build, 0)<24
    )
    then 4 else 5 end
$$;
revoke all on function public.room_min_players(uuid) from public, anon, authenticated;
grant execute on function public.room_min_players(uuid) to service_role;

-- Join, queue seating and build changes hold the room lock while recording
-- the capability, so a deal cannot pass its recheck on a superseded build.
create function private.record_client_build(p_room uuid, p_user uuid, p_build integer)
returns void language sql set search_path = public, pg_temp as $$
  insert into public.room_presence(room_id, user_id, heard_at, client_build)
    select p_room, p_user, last_seen, p_build from public.room_players
      where room_id=p_room and user_id=p_user and not kicked
        and (p_build is not null or exists (
          select 1 from public.room_presence
          where room_id=p_room and user_id=p_user and client_build is not null
        ))
  on conflict(room_id, user_id) do update set client_build=excluded.client_build
  where room_presence.client_build is distinct from excluded.client_build
$$;
revoke all on function private.record_client_build(uuid, uuid, integer) from public, anon, authenticated;

create function public.join_room_with_build(
  p_code text, p_user uuid, p_name text, p_gender text, p_client_build integer
) returns jsonb language plpgsql security definer set search_path = public, pg_temp as $$
declare joined jsonb; r uuid;
begin
  joined := public.join_room_atomic(p_code, p_user, p_name, p_gender);
  r := (joined->>'roomId')::uuid;
  if coalesce(p_client_build, 0)<24 and exists (
    select 1 from public.rooms where id=r and status='playing' and settings->>'fourPlayerOnline'='true'
  ) then raise exception 'PHASE_CLOSED'; end if;
  perform private.record_client_build(r, p_user, p_client_build);
  return joined;
end $$;
revoke all on function public.join_room_with_build(text, uuid, text, text, integer) from public, anon, authenticated;
grant execute on function public.join_room_with_build(text, uuid, text, text, integer) to service_role;

create function public.presence_beat_with_build(p_room uuid, p_user uuid, p_client_build integer)
returns boolean language plpgsql security definer set search_path = public, pg_temp as $$
declare previous_build integer; four_player_match boolean;
begin
  select client_build into previous_build from public.room_presence where room_id=p_room and user_id=p_user;
  if previous_build is distinct from p_client_build then
    select status='playing' and settings->>'fourPlayerOnline'='true'
      into four_player_match from public.rooms where id=p_room for update;
    if four_player_match and coalesce(p_client_build, 0)<24 then return false; end if;
    if not public.presence_beat(p_room, p_user) then return false; end if;
    perform private.record_client_build(p_room, p_user, p_client_build);
    return true;
  end if;
  return public.presence_beat(p_room, p_user);
end $$;
revoke all on function public.presence_beat_with_build(uuid, uuid, integer) from public, anon, authenticated;
grant execute on function public.presence_beat_with_build(uuid, uuid, integer) to service_role;

-- The same user can take a fresh seat later through a legacy entry point.
create function private.clear_departed_client_build() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
begin
  update public.room_presence set client_build=null
   where room_id=old.room_id and user_id=old.user_id and client_build is not null;
  return null;
end $$;
revoke all on function private.clear_departed_client_build() from public, anon, authenticated;
create trigger clear_departed_client_build after delete on public.room_players
for each row execute function private.clear_departed_client_build();

-- The authoritative deal rechecks the gate under the existing room lock.
create or replace function public.apply_match_deal(
  p_room_id uuid,p_host_id uuid,p_roles text[],p_settings jsonb,p_phase_ends_at timestamptz
) returns boolean language plpgsql security definer set search_path=public,pg_temp as $$
declare player_count integer; dealt_count integer; connected_count integer; minimum integer := 5;
begin
  if p_roles is null or array_length(p_roles,1) is null or exists(
    select 1 from unnest(p_roles) dealt(role_name)
      where role_name not in ('mafia','silencer','doctor','detective','elder','sniper','citizen')) then return false; end if;
  perform 1 from public.rooms where id=p_room_id and host_id=p_host_id and status='lobby' for update;
  if not found then return false; end if;

  select count(*)::integer into player_count from public.room_players
    where room_id=p_room_id and not kicked;
  if player_count=4 then minimum := public.room_min_players(p_room_id); end if;
  if public.lobby_ready_on() then
    select count(*)::integer into connected_count from public.room_players
      where room_id=p_room_id and not kicked and status='connected' and connected;
    if connected_count<minimum or exists(select 1 from public.room_players
      where room_id=p_room_id and not kicked and status='connected' and connected and not lobby_ready)
    then raise exception 'NOT_READY'; end if;
  end if;
  if player_count<>array_length(p_roles,1) then return false; end if;
  if player_count=4 and (minimum<>4 or
    array(select role_name from unnest(p_roles) dealt(role_name) order by role_name)
      <> array['citizen','citizen','doctor','mafia'])
  then return false; end if;

  with ordered as (
    select user_id,row_number() over(order by seat)::integer position
      from public.room_players where room_id=p_room_id and not kicked)
  update public.room_players player set role=p_roles[ordered.position],saw_role=false
    from ordered where player.room_id=p_room_id and player.user_id=ordered.user_id;
  get diagnostics dealt_count=row_count;
  if dealt_count<>player_count then raise exception 'incomplete role deal'; end if;
  update public.room_players set alive=false where room_id=p_room_id and kicked;
  update public.rooms set status='playing',settings=coalesce(p_settings,'{}'::jsonb)||settings||jsonb_build_object(
      'silencerEnabled','silencer'=any(p_roles),
      'elderEnabled','elder'=any(p_roles),
      'sniperEnabled','sniper'=any(p_roles))
      || case when player_count=4 then jsonb_build_object(
        'fourPlayerOnline',true,
        'roleCounts',jsonb_build_object('mafia',1,'doctor',1,'citizen',2))
        else '{}'::jsonb end
    where id=p_room_id;
  update public.room_state set phase='reveal',phase_number=1,phase_ends_at=p_phase_ends_at,
    public_data=jsonb_build_object('playerCount',player_count,'rosterSeats',
      (select jsonb_agg(seat order by seat) from public.room_players
        where room_id=p_room_id and not kicked)) where room_id=p_room_id;
  if not found then raise exception 'room state missing'; end if;
  return true;
end $$;

-- Keep the listing shape and report the compatible minimum.
create or replace function public.public_room_listing_v2(p_user uuid)
returns table (
  code text, title text, players int, capacity int, min_players int,
  voice boolean, waiting boolean
)
language plpgsql security definer set search_path=public,pg_temp stable as $$
begin
  if public.safety_restricted(p_user,'public_rooms') then return; end if;
  return query
  with seats as (select * from public.public_lobby_seats()),
  listed as (
    select r.id, r.code, r.title, r.created_at, r.system_pool is not null as waiting,
      coalesce(s.players,0) as players,
      case when r.settings->>'maxPlayers' in ('5','8','10','15')
        then (r.settings->>'maxPlayers')::int else 10 end as capacity,
      coalesce((r.settings->>'voice')::boolean,true) as voice
    from public.rooms r left join seats s on s.room_id=r.id
    where r.visibility='public' and r.status='lobby'
      and not (p_user=any(coalesce(r.banned_user_ids,'{}'::uuid[])))
  ),
  shown as (
    select * from listed l where l.players>0 or l.waiting
  )
  select sh.code, sh.title, sh.players, sh.capacity, public.room_min_players(sh.id), sh.voice, sh.waiting
  from shown sh
  where public.safety_room_compatible(sh.id, p_user)
  order by (sh.players >= sh.capacity), sh.waiting, greatest(public.room_min_players(sh.id) - sh.players, 0),
    sh.players desc, sh.created_at desc
  limit 50;
end $$;
