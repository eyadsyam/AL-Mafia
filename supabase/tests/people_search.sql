-- Contract for 20261119002500_people_search. Rolled back.
begin;

create function pg_temp.ps_user(p_handle text, p_name text) returns uuid language plpgsql as $$
declare u uuid := gen_random_uuid();
begin
  insert into auth.users(id,email,email_confirmed_at,is_anonymous) values(u,null,null,true);
  insert into public.player_directory(user_id,handle,handle_norm,display_name,name_norm)
    values(u,p_handle,public.directory_norm(p_handle),p_name,public.directory_name_norm(p_name));
  return u;
end $$;

create function pg_temp.ps_handles(p jsonb) returns text[] language sql as $$
  select coalesce(array_agg(r->>'handle' order by ord),'{}')
    from jsonb_array_elements(p->'rows') with ordinality as t(r, ord)
$$;

do $$
declare
  me uuid := pg_temp.ps_user('me_ps', 'Me Searcher');
  a uuid := pg_temp.ps_user('qzomar', 'Qzomar');                 -- exact username
  b uuid := pg_temp.ps_user('qzomar_k', 'Qzomar Khaled');        -- starts with
  c uuid := pg_temp.ps_user('ali_ps', 'Ali Qzomar');           -- a word starts with
  d uuid := pg_temp.ps_user('x_ps', 'Ahmedqzomari');           -- anywhere
  e uuid := pg_temp.ps_user('hidden_qzomar', 'Qzomar Hidden');   -- not searchable
  f uuid := pg_temp.ps_user('blocked_qzomar', 'Qzomar Blocked'); -- blocked
  g uuid := pg_temp.ps_user('nobody_qzomar', 'Qzomar Nobody');   -- asks nobody
  h uuid := pg_temp.ps_user('عمرقز_ps', 'عُمَرقز');               -- Arabic, diacritics
  s jsonb; p jsonb; hs text[]; i int;
begin
  update public.economy_config set friends_enabled=true, directory_queries_per_minute=120;
  update public.player_directory set searchable=false where user_id=e;
  insert into public.player_blocks(blocker_id,blocked_id) values(f,me);
  update public.player_directory set who_can_add='nobody' where user_id=g;

  -- Anywhere in the name or the username, best first.
  s := public.directory_search(me,'qzomar',0);
  hs := pg_temp.ps_handles(s);
  assert hs[1]='qzomar', 'exact username first: '||hs::text;
  assert hs[2]='qzomar_k' or hs[2]='nobody_qzomar', 'a start next: '||hs::text;
  assert 'ali_ps'=any(hs) and 'x_ps'=any(hs), 'word start and anywhere found: '||hs::text;
  assert array_position(hs,'ali_ps') < array_position(hs,'x_ps'), 'word start before anywhere: '||hs::text;
  assert not 'hidden_qzomar'=any(hs), 'hidden player shown';
  assert not 'blocked_qzomar'=any(hs), 'blocked player shown';
  assert not 'me_ps'=any(hs), 'myself shown';
  -- Case and spacing do not matter; one letter is not a search.
  assert pg_temp.ps_handles(public.directory_search(me,'QZOMAR KH',0)) = array['qzomar_k'],
    pg_temp.ps_handles(public.directory_search(me,'QZOMAR KH',0))::text;
  assert jsonb_array_length(public.directory_search(me,'o',0)->'rows')=0;
  -- Arabic: diacritics and the hamza forms are folded.
  assert 'عمرقز_ps'=any(pg_temp.ps_handles(public.directory_search(me,'عمرقز',0))),
    public.directory_search(me,'عمرقز',0)::text;

  -- Each row says where we stand and whether a request can go.
  s := public.directory_search(me,'qzomar',0);
  assert (select r->>'rel' from jsonb_array_elements(s->'rows') r where r->>'handle'='qzomar')='none';
  assert (select (r->>'canAdd')::boolean from jsonb_array_elements(s->'rows') r where r->>'handle'='qzomar');
  assert not (select (r->>'canAdd')::boolean from jsonb_array_elements(s->'rows') r
              where r->>'handle'='nobody_qzomar'), 'nobody rule offered';
  assert not (s::text like '%'||a::text||'%'), 'a stranger id left the server';

  -- The whole loop: ask from search, he sees it, he accepts.
  perform public.friend_request_by_handle(me,'qzomar');
  assert (select r->>'rel' from jsonb_array_elements(public.directory_search(me,'qzomar',0)->'rows') r
          where r->>'handle'='qzomar')='sent';
  assert (select r->>'rel' from jsonb_array_elements(public.directory_search(a,'me_ps',0)->'rows') r
          where r->>'handle'='me_ps')='received';
  assert (select (r->>'canAdd')::boolean from jsonb_array_elements(public.directory_search(a,'me_ps',0)->'rows') r
          where r->>'handle'='me_ps'), 'asking back must stay open';
  perform public.friend_request_by_handle(a,'me_ps');   -- asking back accepts
  assert public.directory_is_friend(me,a);
  assert public.directory_rel(a,me)='friend';

  -- The profile: public facts for a stranger, no id; the id once linked.
  p := public.directory_profile(me,'@qzomar_k');
  assert p->>'name'='Qzomar Khaled' and p->>'rel'='none' and not (p ? 'userId'), p::text;
  assert (p->>'matches')::int=0 and (p->>'matchesTogether')::int=0, p::text;
  p := public.directory_profile(me,'qzomar');
  assert p->>'rel'='friend' and (p->>'userId')::uuid=a, p::text;
  -- Unknown, hidden, blocked and myself all answer alike.
  foreach s in array array['"nosuch_ps"','"hidden_qzomar"','"blocked_qzomar"','"me_ps"']::jsonb[] loop
    begin perform public.directory_profile(me, s#>>'{}'); assert false, 'profile shown: '||s::text;
    exception when others then assert sqlerrm='NOT_ALLOWED', sqlerrm; end;
  end loop;
  -- A hidden player I already have a link with still opens.
  update public.player_directory set searchable=false where user_id=a;
  assert public.directory_profile(me,'qzomar')->>'rel'='friend';

  -- Paging: 20 a page, «more» when there is a next one.
  for i in 1..25 loop perform pg_temp.ps_user('qzpager'||i||'_ps', 'Qzpager '||i); end loop;
  s := public.directory_search(me,'qzpager',0);
  assert jsonb_array_length(s->'rows')=20 and (s->>'more')::boolean, s::text;
  s := public.directory_search(me,'qzpager',1);
  assert jsonb_array_length(s->'rows')=5 and not (s->>'more')::boolean, s::text;

  -- The rate limit still holds.
  update public.economy_config set directory_queries_per_minute=1;
  delete from public.directory_queries where user_id=me;
  perform public.directory_search(me,'qzomar',0);
  begin perform public.directory_search(me,'qzomar',0); assert false, 'rate limit gone';
  exception when others then assert sqlerrm='RATE_LIMITED', sqlerrm; end;

  raise notice 'people_search PASS';
end $$;

rollback;
