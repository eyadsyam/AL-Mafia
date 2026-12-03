begin;
do $$
declare
  r uuid := gen_random_uuid();
  h uuid := gen_random_uuid();
  g uuid := gen_random_uuid();
  c uuid := gen_random_uuid();
  d uuid := gen_random_uuid();
begin
  insert into auth.users(id) values (h),(g),(c),(d);
  insert into public.rooms(id, code, host_id, match_seed, status)
    values (r,'REVEAL',h,1,'playing');
  insert into public.room_state(room_id,phase,phase_number,phase_ends_at)
    values (r,'reveal',1,now()-interval '15 seconds');
  insert into public.room_players(room_id,user_id,name,seat,role,last_seen) values
    (r,h,'Host',0,'mafia',now()-interval '2 minutes'),
    (r,g,'Guest',1,'doctor',now()-interval '2 minutes'),
    (r,c,'Third',2,'citizen',now()-interval '2 minutes'),
    (r,d,'Fourth',3,'citizen',now()-interval '2 minutes');

  -- One absent seat can be struck while three fresh beats keep the match live.
  insert into public.room_presence(room_id,user_id,heard_at) values (r,h,now()),(r,g,now()),(r,c,now());
  perform public.age_presence();
  assert (select not alive from public.room_players where room_id=r and user_id=d);
  perform public.archive_abandoned_rooms();
  assert (select status='playing' from public.rooms where id=r);
  assert exists(select 1 from public.room_clock_due(6) where room_id=r and phase='reveal');

  -- Presence ages out at 90 seconds. Keep the clock's chance to publish the
  -- result during the archive grace even after all the connected bits flipped.
  update public.room_presence set heard_at=now()-interval '2 minutes' where room_id=r;
  perform public.age_presence();
  assert not exists(select 1 from public.room_players where room_id=r and connected);
  perform public.archive_abandoned_rooms();
  assert (select status='playing' from public.rooms where id=r), 'archive ignored the five-minute idle grace';
  assert exists(select 1 from public.room_clock_due(6) where room_id=r and phase='reveal');

  update public.room_presence set heard_at=now()-interval '6 minutes' where room_id=r;
  update public.room_players set last_seen=now()-interval '6 minutes' where room_id=r;
  assert (select public_data->>'outcome'='mafia' from public.room_state where room_id=r);
  perform public.archive_abandoned_rooms();
  assert exists(select 1 from public.room_clock_due(6) where room_id=r and phase='reveal'),
    'an outcome decided by strikes must still reach its result';
  -- A separate undecided idle case: fresh data is deliberately retained above
  -- to let the clock finalize it. An undecided room can be abandoned.
  update public.room_state set public_data=public_data-'outcome' where room_id=r;
  assert public.archive_abandoned_rooms()>=1;
  assert (select status='finished' and ended_at is not null from public.rooms where id=r);
end $$;
rollback;
