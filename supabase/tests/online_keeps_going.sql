-- Contract for 20261203000100_online_keeps_going. Rolled back.
begin;
do $$
declare
  h uuid:=gen_random_uuid(); a uuid:=gen_random_uuid(); b uuid:=gen_random_uuid();
  c uuid:=gen_random_uuid(); d uuid:=gen_random_uuid();
  r uuid; d0 date:=(now() at time zone 'utc')::date; n int;
  function_count int;
begin
  -- ── A match whose host leaves goes on, with the lowest live connected seat as host.
  r:=gen_random_uuid();
  insert into public.rooms(id,code,host_id,match_seed,status) values(r,'QKGAAA',h,1,'playing');
  insert into public.room_players(room_id,user_id,name,seat,role,alive,connected,status,last_seen) values
    (r,h,'h',0,'citizen',true,true,'connected',now()),
    (r,a,'a',1,'mafia',false,true,'connected',now()),
    (r,b,'b',2,'doctor',true,true,'connected',now()),
    (r,c,'c',3,'citizen',true,true,'connected',now()),
    (r,d,'d',4,'citizen',true,true,'connected',now());
  insert into public.room_state(room_id,phase,phase_number,public_data) values(r,'night',2,'{}');
  assert public.leave_room(r,h)='disconnected';
  assert (select status from public.rooms where id=r)='playing','the match ended with its host';
  assert (select host_id from public.rooms where id=r)=b,'the heir is not the lowest live connected seat';
  assert (select phase from public.room_state where room_id=r)='night','a handover moved the phase';

  -- The old host comes back: a player again, the room stays with the heir.
  update public.room_players set status='connected',connected=true,last_seen=now() where room_id=r and user_id=h;
  assert (select host_id from public.rooms where id=r)=b;

  -- ── A host silent 30 s in a match is replaced by the clock, with no claim.
  update public.room_players set status='away',connected=false,last_seen=now()-interval '40 seconds'
    where room_id=r and user_id=b;
  n:=public.age_presence();
  assert (select host_id from public.rooms where id=r)=h,'a quiet host kept the match: '||(select host_id from public.rooms where id=r);
  -- …but not after only a few seconds.
  update public.room_players set status='away',connected=false,last_seen=now()-interval '10 seconds'
    where room_id=r and user_id=h;
  n:=public.age_presence();
  assert (select host_id from public.rooms where id=r)=h,'a host was replaced after ten seconds';

  -- ── A lobby whose host leaves is handed on; the last one out removes it.
  r:=gen_random_uuid();
  insert into public.rooms(id,code,host_id,match_seed,status) values(r,'QKGAAB',h,2,'lobby');
  insert into public.room_players(room_id,user_id,name,seat,connected,status,last_seen) values
    (r,h,'h',0,true,'connected',now()),(r,a,'a',1,true,'connected',now());
  assert public.leave_room(r,h)='left';
  assert (select host_id from public.rooms where id=r)=a,'the lobby did not change hands';
  assert (select seat from public.room_players where room_id=r and user_id=a)=0,'seats did not re-pack';
  assert public.leave_room(r,a)='left';
  assert not exists(select 1 from public.rooms where id=r),'an empty lobby stayed';

  -- A lobby host away briefly (sharing the invite) keeps the lobby.
  r:=gen_random_uuid();
  insert into public.rooms(id,code,host_id,match_seed,status) values(r,'QKGAAC',h,3,'lobby');
  insert into public.room_players(room_id,user_id,name,seat,connected,status,last_seen) values
    (r,h,'h',0,false,'away',now()-interval '50 seconds'),(r,a,'a',1,true,'connected',now());
  n:=public.age_presence();
  assert (select host_id from public.rooms where id=r)=h,'a lobby host lost the room after 50 s';
  -- Four minutes on WhatsApp: still his seat. Six: given up, the lobby handed on.
  update public.room_players set last_seen=now()-interval '4 minutes' where room_id=r and user_id=h;
  n:=public.age_presence();
  assert exists(select 1 from public.room_players where room_id=r and user_id=h),'a lobby seat went after 4 minutes';
  update public.room_players set last_seen=now()-interval '6 minutes' where room_id=r and user_id=h;
  n:=public.age_presence();
  assert not exists(select 1 from public.room_players where room_id=r and user_id=h),'a lobby seat outlived 6 minutes';
  assert (select host_id from public.rooms where id=r)=a,'the lobby was not handed on';

  -- ── Closing is still the host's, on purpose: close_room's update finishes it.
  r:=gen_random_uuid();
  insert into public.rooms(id,code,host_id,match_seed,status) values(r,'QKGAAD',h,4,'lobby');
  insert into public.room_players(room_id,user_id,name,seat,connected,status,last_seen) values
    (r,h,'h',0,true,'connected',now()),(r,a,'a',1,true,'connected',now());
  delete from public.product_metric_daily where day=d0 and event='online_match';
  update public.rooms set status='playing' where id=r;
  assert (select total from public.product_metric_daily where day=d0 and event='online_match' and prop='started')=1,
    'a start was not counted';
  update public.rooms set status='finished',ended_at=now() where id=r;
  assert (select total from public.product_metric_daily where day=d0 and event='online_match' and prop='closed')=1,
    'a close was not counted';

  -- A result is counted as finished; a room nobody is in as abandoned.
  r:=gen_random_uuid();
  insert into public.rooms(id,code,host_id,match_seed,status) values(r,'QKGAAE',h,5,'playing');
  insert into public.room_players(room_id,user_id,name,seat,connected,status,last_seen) values
    (r,h,'h',0,true,'connected',now());
  insert into public.room_state(room_id,phase,phase_number,public_data) values(r,'result',3,'{"outcome":"town"}');
  update public.rooms set status='finished',ended_at=now() where id=r;
  assert (select total from public.product_metric_daily where day=d0 and event='online_match' and prop='finished')=1;
  r:=gen_random_uuid();
  insert into public.rooms(id,code,host_id,match_seed,status) values(r,'QKGAAF',h,6,'playing');
  insert into public.room_players(room_id,user_id,name,seat,connected,status,last_seen) values
    (r,h,'h',0,false,'left',now()-interval '10 minutes');
  insert into public.room_state(room_id,phase,phase_number,public_data) values(r,'discuss',2,'{}');
  n:=public.archive_abandoned_rooms();
  assert (select total from public.product_metric_daily where day=d0 and event='online_match' and prop='abandoned')=1;

  -- Nobody outside the service role reaches the new helpers.
  assert not has_function_privilege('authenticated','public.room_heir(uuid,uuid)','execute');
  assert not has_function_privilege('anon','public.migrate_host(uuid,uuid,interval)','execute');
end $$;
select 'PASS online keeps going' as result;
rollback;
