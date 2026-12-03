alter table public.match_queue add column client_build integer;

create function public.queue_join_with_build(p_user uuid, p_name text, p_gender text, p_client_build integer)
returns jsonb language plpgsql security definer set search_path = public, pg_temp as $$
declare joined jsonb; r uuid;
begin
  joined := public.queue_join(p_user, p_name, p_gender);
  if joined->>'queued'='true' then
    update public.match_queue set client_build=p_client_build where user_id=p_user;
  else
    r := (joined->>'roomId')::uuid;
    -- queue_join can return an existing seat without taking the room lock.
    perform 1 from public.rooms where id=r for update;
    if coalesce(p_client_build, 0)<24 and exists (
      select 1 from public.rooms where id=r and status='playing' and settings->>'fourPlayerOnline'='true'
    ) then raise exception 'PHASE_CLOSED'; end if;
    perform private.record_client_build(r, p_user, p_client_build);
  end if;
  return joined;
end $$;
revoke all on function public.queue_join_with_build(uuid, text, text, integer) from public, anon, authenticated;
grant execute on function public.queue_join_with_build(uuid, text, text, integer) to service_role;

create function public.queue_status_with_build(p_user uuid, p_client_build integer)
returns jsonb language plpgsql security definer set search_path = public, pg_temp as $$
begin
  update public.match_queue set client_build=p_client_build
   where user_id=p_user and client_build is distinct from p_client_build;
  return public.queue_status(p_user);
end $$;
revoke all on function public.queue_status_with_build(uuid, integer) from public, anon, authenticated;
grant execute on function public.queue_status_with_build(uuid, integer) to service_role;

create or replace function public.queue_make_room(p_users uuid[])
returns integer language plpgsql security definer set search_path = public, pg_temp as $$
declare
  q record; new_code text; room_code text; seed bigint; attempt integer;
  seated integer := 0; outcome text;
begin
  for q in
    select m.user_id, m.name, m.gender, m.client_build
      from unnest(p_users) with ordinality t(uid, ord)
      join public.match_queue m on m.user_id = t.uid
     order by t.ord
  loop
    outcome := 'keep';
    if room_code is null then
      for attempt in 1..8 loop
        select string_agg(substr('ABCDEFGHJKLMNPQRSTUVWXYZ23456789',
          1 + floor(random() * 32)::integer, 1), '') into new_code
          from generate_series(1, 6);
        seed := floor(random() * 2147483647)::bigint;
        begin
          perform public.create_room_atomic(
            new_code, q.user_id, q.name, q.gender, seed,
            jsonb_build_object(
              'visibility', 'public', 'title', 'لعب سريع',
              'settings', jsonb_build_object(
                'maxPlayers', 10, 'voice', true, 'muteAllAtNight', true,
                'speechSeconds', 45, 'discussionSeconds', 180,
                'openVoting', false, 'traceEnabled', true,
                'discussionMode', 'structured', 'confrontationEnabled', true,
                'whisperEnabled', true, 'scenarioCode', 'classic',
                'autoStart', true)));
          room_code := new_code;
          outcome := 'seated';
          exit;
        exception
          when unique_violation then
            outcome := 'retry';
          when others then
            outcome := case when sqlerrm like '%ACCOUNT_RESTRICTED%' or sqlerrm like '%NAME_NOT_ALLOWED%'
                            then 'drop' else 'keep' end;
            exit;
        end;
      end loop;
    else
      begin
        perform public.join_room_atomic(room_code, q.user_id, q.name, q.gender);
        outcome := 'seated';
      exception when others then
        outcome := case when sqlerrm like '%ACCOUNT_RESTRICTED%' or sqlerrm like '%NAME_NOT_ALLOWED%'
                        then 'drop' else 'keep' end;
      end;
    end if;

    if outcome = 'seated' then
      perform private.record_client_build(
        (select id from public.rooms where code=room_code), q.user_id, q.client_build);
      seated := seated + 1;
      delete from public.match_queue where user_id = q.user_id;
      perform public.metric_note(q.user_id, 'queue', 'matched');
    elsif outcome = 'drop' then
      delete from public.match_queue where user_id = q.user_id;
    end if;
  end loop;
  return seated;
end $$;

create or replace function public.queue_tick()
returns integer language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_now timestamptz := now();
  accepting boolean; work integer := 0; closed_any boolean := false;
  rd record; ids uuid[]; confirmed_ids uuid[]; waiting integer; rid uuid; u uuid;
  made integer; v_room uuid; four_enabled boolean; pick_four boolean;
  round_min integer; round_cap integer; present_compatible integer;
begin
  if not pg_try_advisory_xact_lock(hashtext('match_queue:tick')) then return 0; end if;
  select new_rooms_enabled, four_player_enabled into accepting, four_enabled
    from public.operations_control where singleton = true;

  delete from public.match_queue m
   where exists (
     select 1 from public.room_players p join public.rooms r on r.id = p.room_id
      where p.user_id = m.user_id and not p.kicked and p.status is distinct from 'left'
        and r.status in ('lobby', 'playing'));

  with d as (
    delete from public.match_queue where joined_at < v_now - interval '2 hours' returning user_id)
  select array_agg(user_id) into ids from d;
  if ids is not null then
    work := work + array_length(ids, 1);
    perform public.push_enqueue('queue_expired', ids, '{}'::jsonb,
      'queue_expired:' || to_char((v_now at time zone 'utc')::date, 'YYYY-MM-DD'), interval '6 hours');
    foreach u in array ids loop
      perform public.metric_note(u, 'queue', 'expired');
    end loop;
  end if;

  -- A player looking at the sheet inside an open round is there.
  update public.match_queue set confirmed = true
   where round_id is not null and not confirmed and seen_at >= v_now - interval '15 seconds';

  for rd in
    select m.round_id from public.match_queue m
     where m.round_id is not null
     group by m.round_id
    having max(m.round_deadline) <= v_now or bool_and(m.confirmed)
  loop
    perform 1 from public.match_queue where round_id = rd.round_id for update;
    confirmed_ids := array(
      select m.user_id from public.match_queue m
       where m.round_id = rd.round_id and m.confirmed
       order by m.joined_at, m.user_id);
    round_min := 5;
    if four_enabled and not exists (
      select 1 from public.match_queue q
       where q.user_id=any(confirmed_ids) and coalesce(q.client_build,0)<24
    ) then round_min := 4; end if;
    if cardinality(confirmed_ids) >= round_min and accepting is not false then
      if round_min=4 then
        begin
          made := public.queue_make_room(confirmed_ids);
          if made<4 then raise sqlstate 'P4004'; end if;
        exception when sqlstate 'P4004' then
          -- Avoid leaving a partial room if some of the confirmed seats
          -- became ineligible between confirmation and the atomic joins.
          made := 0;
          delete from public.match_queue q where q.user_id=any(confirmed_ids)
            and (public.safety_restricted(q.user_id,'online')
              or public.safety_restricted(q.user_id,'public_rooms')
              or not public.safety_name_allowed(q.name,'name'));
        end;
      else
        made := public.queue_make_room(confirmed_ids);
      end if;
      if made > 0 then
        select p.room_id into v_room from public.room_players p
          join public.rooms r on r.id = p.room_id
         where p.user_id = confirmed_ids[1] and r.status = 'lobby'
         order by r.created_at desc limit 1;
        perform public.push_enqueue('queue_ready', confirmed_ids, '{}'::jsonb,
          'queue_room:' || coalesce(v_room::text, rd.round_id::text), interval '5 minutes');
      end if;
    end if;
    update public.match_queue
       set misses = (misses + case when confirmed then 0 else 1 end)::smallint,
           round_id = null, round_deadline = null, confirmed = false
     where round_id = rd.round_id;
    delete from public.match_queue where misses >= 2;
    work := work + 1;
    closed_any := true;
  end loop;

  while accepting is not false and not closed_any loop
    select count(*) filter (where not four_enabled or seen_at>=v_now-interval '15 seconds'),
      count(*) filter (where client_build>=24 and seen_at>=v_now-interval '15 seconds')
      into waiting, present_compatible from public.match_queue where round_id is null;
    pick_four := coalesce(four_enabled, false) and present_compatible>=4;
    exit when not pick_four and waiting<5;
    round_cap := case when four_enabled then 8 else 10 end;
    rid := gen_random_uuid();
    with picked as (
      select user_id from public.match_queue
       where round_id is null
         and (not four_enabled or seen_at>=v_now-interval '15 seconds')
         and (not pick_four or client_build>=24)
       order by joined_at, user_id
       limit round_cap
       for update),
    upd as (
      update public.match_queue m
         set round_id = rid, round_deadline = v_now + interval '60 seconds',
             confirmed = m.seen_at >= v_now - interval '15 seconds'
        from picked where m.user_id = picked.user_id
      returning m.user_id, m.confirmed)
    select array_agg(user_id) filter (where not confirmed) into ids from upd;
    -- Only the ones who are not looking need the push.
    if ids is not null then
      perform public.push_enqueue('queue_ready', ids, '{}'::jsonb,
        'queue_ready:' || rid, interval '2 minutes');
    end if;
    work := work + 1;
  end loop;

  return work;
end $$;
