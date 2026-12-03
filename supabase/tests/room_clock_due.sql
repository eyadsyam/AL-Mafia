-- Run against the empty, migrated SQL harness database.
begin;

do $$
declare
  room uuid := gen_random_uuid();
  grace_seconds constant integer := 6;
begin
  assert public.room_clock_has_due(grace_seconds) is false,
    'an empty clock tick may not enqueue an HTTP request';

  insert into public.rooms (id, code, host_id, status, match_seed)
    values (room, 'CLKDUE', gen_random_uuid(), 'playing', 1);
  insert into public.room_state (room_id, phase, phase_number, phase_ends_at)
    values (room, 'night', 1, now() - interval '5 seconds');
  assert public.room_clock_has_due(grace_seconds) is false,
    'the deadline has passed but the grace has not';
  assert not exists (select 1 from public.room_clock_due(grace_seconds)),
    'the edge query must also wait out the grace';

  update public.room_state set phase_ends_at = now() - interval '6 seconds'
    where room_id = room;
  assert public.room_clock_has_due(grace_seconds) is false,
    'the deadline must be older than the full grace';

  update public.room_state set phase_ends_at = now() - interval '7 seconds'
    where room_id = room;
  assert public.room_clock_has_due(grace_seconds) is true,
    'an overdue playing room must wake the clock';
  assert (select room_id from public.room_clock_due(grace_seconds)) = room,
    'the edge query must find the room that woke the clock';

  -- A finished room is eligible only for its pending, decided result.
  update public.rooms set status = 'finished' where id = room;
  update public.room_state set phase = 'verdict' where room_id = room;
  assert public.room_clock_has_due(grace_seconds) is false,
    'no outcome was recorded';
  update public.room_state set public_data = '{"outcome":"town"}' where room_id = room;
  assert public.room_clock_has_due(grace_seconds) is true,
    'a decided verdict may still need to open the result';
  update public.room_state set phase = 'result' where room_id = room;
  assert public.room_clock_has_due(grace_seconds) is false,
    'the result is already open';

  assert not has_function_privilege('anon', 'public.room_clock_has_due(integer)', 'execute');
  assert not has_function_privilege('authenticated', 'public.room_clock_has_due(integer)', 'execute');
  assert has_function_privilege('service_role', 'public.room_clock_has_due(integer)', 'execute');
end;
$$;

rollback;
