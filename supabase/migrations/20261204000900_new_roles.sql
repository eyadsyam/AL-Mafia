alter table public.economy_config
  add column new_roles_enabled boolean not null default false;
-- Mirror only the public release switch for offline setup and signed-out clients.
alter table public.app_config
  add column new_roles_enabled boolean not null default false;

create function public.new_roles_available() returns boolean
language sql stable security definer set search_path=public,pg_temp as $$
  select coalesce((select new_roles_enabled from public.economy_config limit 1), false)
$$;
revoke all on function public.new_roles_available() from public,anon,authenticated;
grant execute on function public.new_roles_available() to service_role;

alter table public.reward_catalog drop constraint reward_catalog_coin_price_check;
alter table public.reward_catalog add constraint reward_catalog_coin_price_check
  check (coin_price>0 or (coin_price=0 and code in ('guard','undertaker')));
insert into public.reward_catalog(code,coin_price,active,released,kind,slot,sort_order)
values ('role_godfather',3000,false,false,'role',null,930),
       ('guard',0,false,false,'role',null,940),
       ('undertaker',0,false,false,'role',null,950);

create function public.sync_new_role_catalog() returns trigger
language plpgsql set search_path=public,pg_temp as $$
begin
  update public.reward_catalog set active=new.new_roles_enabled, released=new.new_roles_enabled
    where code in ('role_godfather','guard','undertaker');
  update public.app_config set new_roles_enabled=new.new_roles_enabled;
  return new;
end $$;
create trigger economy_sync_new_role_catalog after update of new_roles_enabled on public.economy_config
  for each row when (old.new_roles_enabled is distinct from new.new_roles_enabled)
  execute function public.sync_new_role_catalog();

create or replace function public.user_owns_item(p_user uuid,p_item text)
returns boolean language sql stable security definer set search_path=public,pg_temp as $$
  select p_item in ('guard','undertaker') or public.has_all_access(p_user)
    or exists(select 1 from public.player_inventory where user_id=p_user and item_code=p_item)
$$;

-- Free roles are reflected in the wallet without inventory writes.
alter function public.wallet_snapshot(uuid) rename to wallet_snapshot_pre_new_roles;
create function public.wallet_snapshot(p_user uuid) returns jsonb
language plpgsql security definer set search_path=public,pg_temp as $$
declare snapshot jsonb := public.wallet_snapshot_pre_new_roles(p_user);
begin
  if not public.new_roles_available() then return snapshot; end if;
  return jsonb_set(snapshot,'{owned}',(
    select jsonb_agg(distinct item order by item) from jsonb_array_elements(
      (snapshot->'owned') || '["guard","undertaker"]'::jsonb
    ) as owned(item)
  ));
end $$;
revoke all on function public.wallet_snapshot(uuid) from public,anon,authenticated;
grant execute on function public.wallet_snapshot(uuid) to service_role;

create function public.guard_new_room_roles() returns trigger
language plpgsql set search_path=public,pg_temp as $$
begin
  if new.status='lobby' and not public.new_roles_available() and (
    new.settings @> '{"guardEnabled":true}' or new.settings @> '{"undertakerEnabled":true}'
    or new.settings @> '{"godfatherEnabled":true}'
    or exists (
      select 1 from jsonb_each_text(coalesce(new.settings->'roleCounts','{}')) as counts(role,n)
      where role in ('guard','undertaker','godfather') and n ~ '^[1-9][0-9]*$'
    )
  ) then raise exception 'NEW_ROLES_DISABLED'; end if;
  return new;
end $$;
create trigger rooms_guard_new_roles before insert or update of settings on public.rooms
  for each row execute function public.guard_new_room_roles();

alter table public.room_players drop constraint room_players_role_valid;
alter table public.room_players add constraint room_players_role_valid check (
  role is null or role in ('mafia','silencer','doctor','detective','elder','sniper','citizen',
                           'guard','undertaker','godfather'));
alter table public.night_actions drop constraint night_actions_action_valid;
alter table public.night_actions add constraint night_actions_action_valid check (
  action in ('kill','silence','protect','investigate','suspect','skip','reveal','guard','undertake'));

create or replace function public.is_mafia_team(p_role text)
returns boolean language sql immutable set search_path=public,pg_temp as $$
  select p_role in ('mafia','silencer','godfather')
$$;

-- The mask columns are service-only. Persist the actor's result so retries neither
-- spend the mask twice nor return a stronger answer for the same read.
alter table public.night_actions
  add column mask_eligible boolean not null default false,
  add column godfather_masked boolean not null default false,
  add column mask_override text;
-- Build 23 uses the same explicit night/action/target/bullet receipt query.
-- Retain pre-existing RLS and column access without granting the new fields.
revoke select on public.night_actions from public,anon,authenticated;
grant select(room_id,night,actor_id,action,target_id,note,action_id,created_at,used_bullet)
  on public.night_actions to anon,authenticated;


create function public.record_godfather_mask() returns trigger
language plpgsql set search_path=public,pg_temp as $$
begin
  new.godfather_masked := false;
  if not new.mask_eligible or new.action<>'investigate' then return new; end if;
  perform pg_advisory_xact_lock(hashtextextended('godfather_mask:'||new.room_id::text||':'||new.target_id::text, 41));
  new.godfather_masked := not exists (
    select 1 from public.night_actions a
    where a.room_id=new.room_id and a.target_id=new.target_id and a.godfather_masked
  );
  return new;
end $$;
revoke all on function public.record_godfather_mask() from public,anon,authenticated;
create trigger night_action_record_godfather_mask before insert on public.night_actions
  for each row execute function public.record_godfather_mask();

create or replace function public.guard_one_investigation() returns trigger
language plpgsql set search_path=public,pg_temp as $$
begin
  if old.action in ('investigate','undertake') and old.target_id is not null then
    if new.action <> old.action or new.target_id is distinct from old.target_id then
      raise exception 'ALREADY_INVESTIGATED' using errcode='P0001';
    end if;
    new.godfather_masked := old.godfather_masked;
    new.mask_eligible := old.mask_eligible;
    new.mask_override := old.mask_override;
  end if;
  return new;
end $$;

create or replace function public.guard_team_bullet() returns trigger
language plpgsql security definer set search_path=public,pg_temp as $$
begin
  if not new.used_bullet then return new; end if;
  if not exists(select 1 from public.room_players p
      where p.room_id=new.room_id and p.user_id=new.actor_id and p.role in ('mafia','godfather')) then
    return new;
  end if;
  perform pg_advisory_xact_lock(hashtextextended('team_bullet:'||new.room_id::text, 41));
  if exists(select 1 from public.night_actions a
      join public.room_players p on p.room_id=a.room_id and p.user_id=a.actor_id
     where a.room_id=new.room_id and a.used_bullet and a.actor_id<>new.actor_id
       and p.role in ('mafia','godfather')) then
    raise exception 'BULLET_SPENT' using errcode='P0001';
  end if;
  return new;
end;
$$;
revoke all on function public.guard_team_bullet() from public,anon,authenticated;

create or replace function public.apply_match_deal(
  p_room_id uuid,p_host_id uuid,p_roles text[],p_settings jsonb,p_phase_ends_at timestamptz
) returns boolean language plpgsql security definer set search_path=public,pg_temp as $$
declare player_count integer; dealt_count integer; connected_count integer; minimum integer := 5;
begin
  if p_roles is null or array_length(p_roles,1) is null or exists(
    select 1 from unnest(p_roles) dealt(role_name)
      where role_name not in ('mafia','silencer','doctor','detective','elder','sniper','citizen','guard','undertaker','godfather')) then return false; end if;
  perform 1 from public.rooms where id=p_room_id and host_id=p_host_id and status='lobby' for update;
  if not found then return false; end if;

  select count(*)::integer into player_count from public.room_players
    where room_id=p_room_id and not kicked;
  if p_roles && array['guard','undertaker','godfather'] then
    if not public.new_roles_available() then raise exception 'NEW_ROLES_DISABLED'; end if;
    if exists (
      select 1 from public.room_players p
      left join public.room_presence b using (room_id, user_id)
      where p.room_id=p_room_id and not p.kicked and coalesce(b.client_build,0)<24
    ) then raise exception 'NEW_ROLES_CLIENT_REQUIRED'; end if;
    if ('guard'=any(p_roles) and player_count<6)
      or ('undertaker'=any(p_roles) and player_count<6)
      or ('godfather'=any(p_roles) and player_count<11)
      or (p_roles @> array['guard','undertaker','godfather'] and player_count<14)
    then return false; end if;
  end if;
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
      || case when p_roles && array['guard','undertaker','godfather'] then jsonb_build_object(
        'guardEnabled','guard'=any(p_roles),
        'undertakerEnabled','undertaker'=any(p_roles),
        'godfatherEnabled','godfather'=any(p_roles))
        else '{}'::jsonb end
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


-- Deaths are public. Freeze which ones predate this night without looking
-- at the Undertaker's seat, or publishing any information about a read.
create function public.freeze_night_dead_seats() returns trigger
language plpgsql security definer set search_path=public,pg_temp as $$
begin
  if new.phase='night' and (old.phase <> 'night' or old.phase_number <> new.phase_number)
     and exists (select 1 from public.rooms r where r.id=new.room_id and
       r.settings @> '{"undertakerEnabled":true}')
  then
    new.public_data := coalesce(new.public_data,'{}') || jsonb_build_object(
      'deadBeforeNightSeats', coalesce((select jsonb_agg(p.seat order by p.seat)
        from public.room_players p where p.room_id=new.room_id and not p.alive and p.role is not null),
        '[]'::jsonb));
  end if;
  return new;
end $$;
revoke all on function public.freeze_night_dead_seats() from public,anon,authenticated;
create trigger room_state_freeze_night_dead_seats before update of phase,phase_number
  on public.room_state for each row execute function public.freeze_night_dead_seats();

alter function public.economy_capabilities(uuid) rename to economy_capabilities_pre_new_roles;
create function public.economy_capabilities(p_user uuid) returns jsonb
language sql stable security definer set search_path=public,pg_temp as $$
  select public.economy_capabilities_pre_new_roles(p_user) ||
    jsonb_build_object('newRoles', public.new_roles_available())
$$;
revoke all on function public.economy_capabilities(uuid) from public,anon,authenticated;
grant execute on function public.economy_capabilities(uuid) to service_role;

create function public.room_has_new_roles(p_settings jsonb) returns boolean
language sql immutable set search_path=public,pg_temp as $$
  select coalesce(p_settings @> '{"guardEnabled":true}' or
    p_settings @> '{"undertakerEnabled":true}' or p_settings @> '{"godfatherEnabled":true}', false)
$$;
revoke all on function public.room_has_new_roles(jsonb) from public,anon,authenticated;

create or replace function public.join_room_with_build(
  p_code text, p_user uuid, p_name text, p_gender text, p_client_build integer
) returns jsonb language plpgsql security definer set search_path = public, pg_temp as $$
declare joined jsonb; r uuid;
begin
  joined := public.join_room_atomic(p_code, p_user, p_name, p_gender);
  r := (joined->>'roomId')::uuid;
  if coalesce(p_client_build, 0)<24 and exists (
    select 1 from public.rooms where id=r and status='playing' and (
      settings->>'fourPlayerOnline'='true' or public.room_has_new_roles(settings)
    )
  ) then raise exception 'PHASE_CLOSED'; end if;
  perform private.record_client_build(r, p_user, p_client_build);
  return joined;
end $$;

create or replace function public.presence_beat_with_build(p_room uuid, p_user uuid, p_client_build integer)
returns boolean language plpgsql security definer set search_path = public, pg_temp as $$
declare previous_build integer; requires_newer_build boolean;
begin
  select client_build into previous_build from public.room_presence where room_id=p_room and user_id=p_user;
  if previous_build is distinct from p_client_build then
    select status='playing' and (
      settings->>'fourPlayerOnline'='true' or public.room_has_new_roles(settings)
    )
      into requires_newer_build from public.rooms where id=p_room for update;
    if requires_newer_build and coalesce(p_client_build, 0)<24 then return false; end if;
    if not public.presence_beat(p_room, p_user) then return false; end if;
    perform private.record_client_build(p_room, p_user, p_client_build);
    return true;
  end if;
  return public.presence_beat(p_room, p_user);
end $$;
