begin;
do $$
declare r uuid:=gen_random_uuid(); h uuid:=gen_random_uuid(); stale uuid:=gen_random_uuid(); live uuid:=gen_random_uuid();
begin
  insert into public.rooms(id,code,host_id,match_seed,status)
    values(r,'LLHAAA',h,1,'lobby');
  insert into public.room_players(room_id,user_id,name,seat,status,connected,last_seen)
    values(r,h,'host',0,'connected',true,now()),
          (r,stale,'stale',1,'connected',true,now()-interval '31 seconds'),
          (r,live,'live',2,'connected',true,now());

  -- A guest leaving changes the seats and nothing else.
  assert public.leave_room(r,stale)='left';
  assert (select host_id from public.rooms where id=r)=h, 'a guest leaving moved the host';
  assert (select status from public.rooms where id=r)='lobby', 'a guest leaving closed the room';

  -- The host leaving hands the lobby on (20261203000100_online_keeps_going).
  assert public.leave_room(r,h)='left';
  assert (select status from public.rooms where id=r)='lobby', 'the host left and the lobby closed';
  assert (select host_id from public.rooms where id=r)=live, 'nobody took the lobby';

  -- In a match the host leaving is a disconnection, and the match goes on.
  r:=gen_random_uuid();
  insert into public.rooms(id,code,host_id,match_seed,status) values(r,'LLHAAB',h,2,'playing');
  insert into public.room_players(room_id,user_id,name,seat,status,connected,last_seen)
    values(r,h,'host',0,'connected',true,now()),(r,live,'live',1,'connected',true,now());
  insert into public.room_state(room_id,phase,phase_number,public_data) values(r,'discuss',2,'{}');
  assert public.leave_room(r,live)='disconnected', 'a guest leaving a match ends only their seat';
  assert (select status from public.rooms where id=r)='playing';
  update public.room_players set status='connected', connected=true where room_id=r and user_id=live;
  assert public.leave_room(r,h)='disconnected';
  assert (select status from public.rooms where id=r)='playing', 'the host left and the match ended';
  assert (select host_id from public.rooms where id=r)=live, 'nobody took the match';
  assert (select public_data->>'outcome' from public.room_state where room_id=r) is null,
    'leaving invented a winner';
end $$;
select 'PASS host leaving hands the room on' as result;
rollback;
