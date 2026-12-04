-- Local P4 rollout, compatibility and private answer contract.
begin;
do $$
declare
  r uuid := gen_random_uuid();
  lobby uuid := gen_random_uuid();
  d uuid := gen_random_uuid();
  g uuid := gen_random_uuid();
  u uuid := gen_random_uuid();
  dead uuid := gen_random_uuid();
  later uuid := gen_random_uuid();
  legacy uuid := gen_random_uuid();
  next_player uuid;
  deck text[] := array['mafia','guard','citizen','citizen','citizen','citizen'];
begin
  if public.new_roles_available() or (select count(*) from public.reward_catalog
    where code in ('role_godfather','guard','undertaker') and not active and not released)<>3
  then raise exception 'new roles were active by default'; end if;
  if not public.user_owns_item(d,'guard') or not public.user_owns_item(d,'undertaker')
    or public.user_owns_item(d,'role_godfather') then raise exception 'ownership mismatch'; end if;

  begin
    insert into public.rooms(id,code,host_id,match_seed,settings)
      values(lobby,'NWRKA2',d,5,'{"guardEnabled":true}');
    raise exception 'accepted a new-role lobby with the flag off';
  exception when raise_exception then if sqlerrm<>'NEW_ROLES_DISABLED' then raise; end if; end;

  update public.economy_config set new_roles_enabled=true;
  if not public.new_roles_available() or (select count(*) from public.reward_catalog
    where code in ('role_godfather','guard','undertaker') and active and released)<>3
  then raise exception 'catalog missed the flag'; end if;
  insert into auth.users(id,email) values(d,'p4-roles@example.test');
  if not (public.wallet_snapshot(d)->'owned' @> '["guard","undertaker"]'::jsonb)
    then raise exception 'wallet omitted free roles'; end if;
  insert into public.rooms(id,code,host_id,match_seed,settings)
    values(lobby,'NWRKA2',d,5,'{"guardEnabled":true}');
  insert into public.room_state(room_id,phase,phase_number) values(lobby,'lobby',1);
  for i in 0..5 loop
    next_player := case i when 0 then d when 1 then legacy else gen_random_uuid() end;
    insert into public.room_players(room_id,user_id,name,seat) values(lobby,next_player,'Seat '||i,i);
    insert into public.room_presence(room_id,user_id,heard_at,client_build)
      values(lobby,next_player,now(),case i when 1 then 23 else 24 end)
      on conflict (room_id,user_id) do update set client_build=excluded.client_build;
  end loop;
  begin
    perform public.apply_match_deal(lobby,d,deck,'{"guardEnabled":true}',now());
    raise exception 'dealt to a legacy client';
  exception when raise_exception then if sqlerrm<>'NEW_ROLES_CLIENT_REQUIRED' then raise; end if; end;

  insert into public.rooms(id,code,host_id,match_seed,status,settings)
    values(r,'NWRKB2',d,5,'playing','{"undertakerEnabled":true,"godfatherEnabled":true}');
  insert into public.room_players(room_id,user_id,name,seat,role,alive)
    values(r,d,'D',0,'detective',true),(r,g,'G',1,'godfather',true),
      (r,u,'U',2,'undertaker',true),(r,dead,'Dead',3,'citizen',false),
      (r,later,'Later',4,'guard',true);
  insert into public.room_state(room_id,phase,phase_number) values(r,'reveal',1);
  update public.room_state set phase='night' where room_id=r;
  update public.room_players set alive=false where room_id=r and user_id=later;
  if (select public_data->'deadBeforeNightSeats' from public.room_state where room_id=r) <> '[3]'::jsonb
    then raise exception 'eligible dead seats not frozen'; end if;

  insert into public.night_actions(room_id,night,actor_id,action,target_id,mask_override)
    values(r,1,d,'investigate',g,'unclear');
  insert into public.night_actions(room_id,night,actor_id,action,target_id)
    values(r,1,u,'undertake',dead);
  begin
    update public.night_actions set target_id=later where room_id=r and night=1 and actor_id=u;
    raise exception 'a second Undertaker read was accepted';
  exception when raise_exception then if sqlerrm<>'ALREADY_INVESTIGATED' then raise; end if; end;

  update public.room_state set phase_number=2 where room_id=r;
  insert into public.night_actions(room_id,night,actor_id,action,target_id,mask_eligible)
    values(r,2,d,'investigate',g,true);
  insert into public.night_actions(room_id,night,actor_id,action,target_id,mask_eligible)
    values(r,2,d,'investigate',g,true) on conflict (room_id,night,actor_id)
    do update set godfather_masked=excluded.godfather_masked;
  update public.room_state set phase_number=3 where room_id=r;
  insert into public.night_actions(room_id,night,actor_id,action,target_id,mask_eligible)
    values(r,3,d,'investigate',g,true);
  if (select array_agg(godfather_masked order by night) from public.night_actions
     where room_id=r and actor_id=d) <> array[false,true,false] then
    raise exception 'mask spent on wrong read or retry';
  end if;
  if has_column_privilege('authenticated','public.night_actions','godfather_masked','SELECT')
    or has_column_privilege('anon','public.night_actions','mask_override','SELECT') then
    raise exception 'mask columns readable by clients';
  end if;
end $$;
rollback;
