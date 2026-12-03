begin;
do $$
declare
  ids uuid[] := array(select gen_random_uuid() from generate_series(1,11));
  r uuid;
begin
  assert (select not four_player_enabled from public.operations_control where singleton);
  insert into auth.users(id) select unnest(ids);
  insert into public.match_queue(user_id,name,gender,client_build)
    select u,'Player '||i,'unspecified',24 from unnest(ids[1:4]) with ordinality as t(u,i);
  assert public.queue_tick()=0, 'flag off opened at four';
  insert into public.match_queue(user_id,name,gender,client_build)
    select u,'Player '||i,'unspecified',24 from unnest(ids[5:11]) with ordinality as t(u,i);
  update public.match_queue q set joined_at=now()+t.i*interval '1 second'
    from unnest(ids) with ordinality as t(u,i) where q.user_id=t.u;
  assert public.queue_tick()=1, 'flag off did not open the legacy round';
  assert (select count(*) from public.match_queue where round_id is not null)=10,
    'flag off did not keep the ten-seat cap';
  assert public.queue_tick()=1, 'flag off did not close the legacy round';
  select room_id into r from public.room_players where user_id=ids[1];
  assert public.room_min_players(r)=5, 'flag off lowered room minimum';

  delete from public.rooms where id=r;
  delete from public.match_queue;
  update public.operations_control set four_player_enabled=true where singleton;
  for i in 1..3 loop
    assert public.queue_join_with_build(ids[i],'Player '||i,'unspecified',24)->>'queued'='true';
  end loop;
  assert public.queue_join_with_build(ids[4],'Old','unspecified',23)->>'queued'='true';
  assert public.queue_tick()=0, 'mixed builds opened a four-seat round';
  perform public.queue_status_with_build(ids[4],24);
  assert public.queue_tick()=1, 'four compatible clients did not open a round';
  assert (select count(*) from public.match_queue where round_id is not null and confirmed)=4,
    'four present clients were not confirmed';
  assert public.queue_tick()=1, 'four confirmed clients did not close the round';
  select room_id into r from public.room_players where user_id=ids[1];
  assert (select count(*) from public.room_players where room_id=r)=4, 'four clients were not seated';
  assert public.room_min_players(r)=4, 'the queue lost the four clients’ build reports';
  delete from public.rooms where id=r;

  insert into public.match_queue(user_id,name,gender,client_build,seen_at,joined_at)
    select u,'Player '||i,'unspecified',24,
      case when i=1 then now()-interval '1 minute' else now() end,now()+i*interval '1 second'
      from unnest(ids) with ordinality as t(u,i);
  assert public.queue_tick()=1, 'the eight-seat round did not open';
  assert (select count(*) from public.match_queue where round_id is not null and confirmed)=8,
    'the round did not confirm eight present clients';
  assert (select round_id is null from public.match_queue where user_id=ids[1]),
    'an earlier absent player displaced a present one';
  assert public.queue_tick()=1, 'the eight-seat round did not close';
  select room_id into r from public.room_players where user_id=ids[2];
  assert (select count(*) from public.room_players where room_id=r)=8, 'eight clients were not seated';
  assert public.room_min_players(r)=4, 'the queue lost the eight clients’ build reports';
  assert not has_column_privilege('authenticated','public.room_presence','client_build','SELECT'),
    'build reports must stay private';
end $$;
rollback;
