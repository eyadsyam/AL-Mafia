-- Keep the last online rules with the other private profile preferences.
alter table public.council_preferences add column last_room_rules jsonb;

create function public.guard_room_rules_choice() returns trigger
language plpgsql set search_path=public,pg_temp as $$
begin
  if new.settings->>'preset' = 'custom' and
    (new.visibility = 'public' or new.settings->>'autoStart' = 'true')
  then raise exception 'RULES_NOT_ALLOWED_HERE'; end if;
  return new;
end $$;

create trigger rooms_guard_rules_choice before insert or update of visibility, settings
on public.rooms for each row execute function public.guard_room_rules_choice();

create function public.save_room_rules_choice(p_user uuid,p_settings jsonb) returns void
language plpgsql set search_path=public,pg_temp as $$
declare
  remembered jsonb;
  room_fields text[] := array['maxPlayers','voice','muteAllAtNight','autoStart',
    'scenarioCode','presentationPack','narratorPack'];
begin
  if p_settings->>'preset' is null then return; end if;
  remembered := case when p_settings->>'preset' = 'custom'
    then p_settings - room_fields
    else jsonb_build_object('preset',p_settings->>'preset') end;
  insert into public.council_preferences(user_id,last_room_rules)
    values(p_user,remembered)
    on conflict (user_id) do update set
      last_room_rules=excluded.last_room_rules,updated_at=now();
end $$;
revoke all on function public.save_room_rules_choice(uuid,jsonb) from public,anon,authenticated;

-- Creating a room from an inherited preference does not write it back over a
-- newer choice. Save only when the host explicitly selects a way.
create function public.create_room_with_rules_choice(
  p_code text,p_host uuid,p_name text,p_gender text,p_seed bigint,p_configuration jsonb
) returns jsonb language plpgsql security definer set search_path=public,pg_temp as $$
declare created jsonb;
begin
  created := public.create_room_atomic(p_code,p_host,p_name,p_gender,p_seed,p_configuration);
  perform public.save_room_rules_choice(p_host,p_configuration->'settings');
  return created;
end $$;
revoke all on function public.create_room_with_rules_choice(text,uuid,text,text,bigint,jsonb)
  from public,anon,authenticated;
grant execute on function public.create_room_with_rules_choice(text,uuid,text,text,bigint,jsonb)
  to service_role;

-- Keep the existing host, phase, capacity and merge rules. A validated full
-- rules choice replaces its predecessor only if the row still matches the
-- settings used to validate it.
create or replace function public.commit_room_settings(p_room uuid, p_host uuid, p_patch jsonb)
returns jsonb language plpgsql security definer set search_path=public,pg_temp as $$
declare r public.rooms%rowtype; cap integer; n integer;
begin
  select * into r from public.rooms where id=p_room for update;
  if not found then raise exception 'ROOM_NOT_FOUND'; end if;
  if r.host_id<>p_host then raise exception 'NOT_HOST'; end if;
  if r.status<>'lobby' then raise exception 'PHASE_CLOSED'; end if;
  if p_patch ? 'expectedSettings' and p_patch->'expectedSettings' is distinct from r.settings
    or p_patch->>'expectLegacy' = 'true' and r.settings ? 'preset'
  then raise exception 'STALE_REVISION'; end if;
  if p_patch ? 'visibility' and p_patch->>'visibility' not in ('private','public') then
    raise exception 'BAD_REQUEST';
  end if;
  cap := (p_patch->'settings'->>'maxPlayers')::integer;
  if cap is not null then
    if cap not in (5,8,10,15) then raise exception 'BAD_REQUEST'; end if;
    select count(*) into n from public.room_players where room_id=p_room and not kicked;
    if cap < n then raise exception 'BAD_REQUEST'; end if;
  end if;
  update public.rooms set
    visibility=coalesce(p_patch->>'visibility',visibility),
    title=case when p_patch ? 'title' then nullif(left(btrim(coalesce(p_patch->>'title','')),40),'') else title end,
    settings=case
      when p_patch ? 'expectedSettings' then p_patch->'settings'
      when p_patch ? 'settings' then coalesce(settings,'{}'::jsonb) || (p_patch->'settings')
      else settings end
    where id=p_room;
  if p_patch ? 'expectedSettings' and
     (p_patch->'settings' is distinct from r.settings or p_patch->>'rememberRules' = 'true')
  then
    perform public.save_room_rules_choice(p_host,p_patch->'settings');
  end if;
  return jsonb_build_object('changed',true);
end $$;

-- Validate the settings and seat order under the same room lock as the deal.
-- Legacy calls keep the old deal contract unless a rules choice raced them.
create function public.apply_checked_match_deal(
  p_room_id uuid, p_host_id uuid, p_roles text[], p_settings jsonb,
  p_phase_ends_at timestamptz, p_expected_settings jsonb, p_expected_roster uuid[]
) returns boolean language plpgsql security definer set search_path=public,pg_temp as $$
declare current_settings jsonb;
begin
  select settings into current_settings from public.rooms
    where id=p_room_id and host_id=p_host_id and status='lobby' for update;
  if not found then return false; end if;
  if p_expected_settings is null then
    if current_settings ? 'preset' then return false; end if;
  elsif current_settings is distinct from p_expected_settings or
    p_expected_roster is distinct from array(
      select user_id from public.room_players
      where room_id=p_room_id and not kicked order by seat
    )
  then return false; end if;
  return public.apply_match_deal(p_room_id,p_host_id,p_roles,p_settings,p_phase_ends_at);
end $$;
revoke all on function public.apply_checked_match_deal(uuid,uuid,text[],jsonb,timestamptz,jsonb,uuid[])
  from public,anon,authenticated;
grant execute on function public.apply_checked_match_deal(uuid,uuid,text[],jsonb,timestamptz,jsonb,uuid[])
  to service_role;
