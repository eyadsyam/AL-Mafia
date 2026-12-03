-- «استناني» for people who are actually there (2026-12-03).
--
-- Measured: 170 joins in 14 days, 12 «جاهز» taps, 62 people waited the full
-- two hours, no room made. A round asked everybody to tap «جاهز» inside 60
-- seconds, even the ones looking at the waiting sheet that second.
--
--   * The waiting sheet asks `status` every 5 s (2 s in a round). Each ask is
--     now a sign of life: whoever asked in the last 15 s is confirmed the
--     moment a round opens, and a round where everybody is there closes on
--     the next tick (≤ 15 s) instead of after 60 s.
--   * Seated players are told: the same «الأوضة كملت!» push, sent when the
--     room is made, so a player who tapped «جاهز» and left the app knows.
--
-- Additive: one column, three functions replaced with the same signatures.

alter table public.match_queue add column if not exists seen_at timestamptz not null default now();

-- Same as 20261119000800, now volatile: the ask is recorded.
create or replace function public.queue_status(p_user uuid)
returns jsonb language plpgsql security definer set search_path = public, pg_temp as $$
declare q public.match_queue; waiting integer; rnd jsonb := null; me jsonb := null;
begin
  update public.match_queue set seen_at = now() where user_id = p_user;
  select count(*) into waiting from public.match_queue;
  select * into q from public.match_queue where user_id = p_user;
  if q.user_id is not null then
    me := jsonb_build_object('confirmed', q.confirmed);
    if q.round_id is not null then
      rnd := (select jsonb_build_object('id', q.round_id, 'deadline', q.round_deadline,
                'confirmed', count(*) filter (where m.confirmed), 'total', count(*))
                from public.match_queue m where m.round_id = q.round_id);
    end if;
  end if;
  return jsonb_build_object(
    'queued', q.user_id is not null, 'count', waiting,
    'round', rnd, 'me', me,
    'room', (select s from (select public.queue_current_seat(p_user) as s) x
              join public.rooms r on r.id = (x.s->>'roomId')::uuid
             where r.status = 'lobby' and r.settings->>'autoStart' = 'true'));
end $$;
revoke all on function public.queue_status(uuid) from public, anon, authenticated;
grant execute on function public.queue_status(uuid) to service_role;

-- Same as 20261119000800 with the two changes above.
create or replace function public.queue_tick()
returns integer language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_now timestamptz := now();
  accepting boolean; work integer := 0; closed_any boolean := false;
  rd record; ids uuid[]; confirmed_ids uuid[]; waiting integer; rid uuid; u uuid;
  made integer; v_room uuid;
begin
  if not pg_try_advisory_xact_lock(hashtext('match_queue:tick')) then return 0; end if;
  select new_rooms_enabled into accepting from public.operations_control where singleton = true;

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
    if coalesce(array_length(confirmed_ids, 1), 0) >= 5 and accepting is not false then
      made := public.queue_make_room(confirmed_ids);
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
    select count(*) into waiting from public.match_queue where round_id is null;
    exit when waiting < 5;
    rid := gen_random_uuid();
    with picked as (
      select user_id from public.match_queue
       where round_id is null
       order by joined_at, user_id
       limit 10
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
revoke all on function public.queue_tick() from public, anon, authenticated;
grant execute on function public.queue_tick() to service_role;
