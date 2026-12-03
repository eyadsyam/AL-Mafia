-- People search (owner 2026-11-19): type «omar» and see everybody whose name
-- or username holds «omar» anywhere, friend or not; open his profile; ask him
-- to be friends, or accept him if he asked first.
--
-- * `directory_search`: any part of the name or the @handle, not only the
--   start. Best first: the exact username or name, then a start, then the
--   start of a word, then anywhere. Friends and players around now first
--   inside each step. Hidden players («ماتظهرنيش في البحث»), blocked pairs
--   and restricted accounts never appear (unchanged).
-- * `directory_row` (search and «ناس قريبة») says where we stand: `rel` is
--   friend / sent / received / none, and `canAdd` whether his privacy lets
--   me ask, so a row shows the one button that works.
-- * `directory_profile`: anyone search can show, by @handle. Public facts
--   only, all from FINISHED online matches (council_match_records is written
--   at the end of a match), so nothing tells a role of a match being played
--   (doc 05). An unknown, hidden or blocked handle answers NOT_ALLOWED alike.
--   His id comes back only when a link already exists between us (he sees
--   it in my lists anyway), so a stranger's id never leaves the server.
--
-- 457 directory rows today: a scan is cheap. A trigram index is added when
-- the extension is there, so a big directory stays fast.

-- LIKE pattern for a normalised substring (the underscore is a wildcard).
create or replace function public.directory_contains(p_norm text)
returns text language sql immutable set search_path=pg_catalog as $$
  select '%' || replace(replace(p_norm,'\','\\'),'_','\_') || '%'
$$;
revoke all on function public.directory_contains(text) from public, anon, authenticated;
grant execute on function public.directory_contains(text) to service_role;

-- Where p_viewer stands with p_user: friend / sent / received / none.
create or replace function public.directory_rel(p_viewer uuid, p_user uuid)
returns text language sql stable security definer set search_path=public,pg_temp as $$
  select coalesce((
    select case when l.accepted_at is not null then 'friend'
                when l.requested_by=p_viewer then 'sent'
                else 'received' end
      from public.friend_links l
     where l.user_lo=least(p_viewer,p_user) and l.user_hi=greatest(p_viewer,p_user)),'none')
$$;
revoke all on function public.directory_rel(uuid,uuid) from public, anon, authenticated;
grant execute on function public.directory_rel(uuid,uuid) to service_role;

-- Whether p_viewer may send p_user a request now: his rule (friend_request,
-- 20261119001000), or a link already there (asking back accepts).
create or replace function public.directory_can_add(p_viewer uuid, p_user uuid)
returns boolean language sql stable security definer set search_path=public,pg_temp as $$
  select p_viewer<>p_user and not public.friends_blocked(p_viewer,p_user) and (
    public.directory_rel(p_viewer,p_user)='received'
    or case coalesce((select who_can_add from public.player_directory where user_id=p_user),'tablemates')
         when 'everyone' then true
         when 'tablemates' then exists(select 1 from public.friends_tablemates(p_viewer,'30 days')
                                        where user_id=p_user)
         else false end)
$$;
revoke all on function public.directory_can_add(uuid,uuid) from public, anon, authenticated;
grant execute on function public.directory_can_add(uuid,uuid) to service_role;

-- The public row, as before plus where we stand.
create or replace function public.directory_row(p_viewer uuid, p_user uuid)
returns jsonb language sql stable security definer set search_path=public,pg_temp as $$
  select jsonb_build_object('handle',d.handle,'name',d.display_name,'gender',d.gender,
      'level',public.directory_level(d.user_id),'state',public.directory_state(d.user_id),
      'friend',public.directory_is_friend(p_viewer,d.user_id),
      'rel',public.directory_rel(p_viewer,d.user_id),
      'canAdd',public.directory_can_add(p_viewer,d.user_id))
    || public.public_cosmetics(d.user_id)
    from public.player_directory d where d.user_id=p_user
$$;

create or replace function public.directory_search(p_user uuid, p_query text, p_page int)
returns jsonb language plpgsql security definer set search_path=public,pg_temp as $$
declare q text := public.directory_norm(p_query);
  qn text := public.directory_name_norm(p_query);
  pg int := greatest(coalesce(p_page,0),0);
  rows jsonb; total int;
begin
  perform public.directory_guard(p_user);
  perform public.directory_rate(p_user);
  if length(q) < 2 then
    return jsonb_build_object('rows','[]'::jsonb,'page',pg,'more',false);
  end if;
  with hits as (
    select d.user_id, d.handle,
      case when d.handle_norm=q or replace(d.name_norm,' ','')=q then 0
           when d.handle_norm like public.directory_like(q)
             or d.name_norm like public.directory_like(qn)
             or replace(d.name_norm,' ','') like public.directory_like(q) then 1
           when d.name_norm like '% '||public.directory_like(qn) then 2
           else 3 end as rank_match,
      public.directory_is_friend(p_user,d.user_id) as friend,
      d.last_seen_at
      from public.player_directory d
     where (d.handle_norm like public.directory_contains(q)
         or d.name_norm like public.directory_contains(qn)
         or replace(d.name_norm,' ','') like public.directory_contains(q))
       and public.directory_visible(p_user, d.user_id)
  ), ranked as (
    select h.*, row_number() over (
        order by rank_match, friend desc, (last_seen_at > now() - interval '3 minutes') desc,
          length(handle), handle) as n
      from hits h
  )
  select coalesce(jsonb_agg(public.directory_row(p_user,r.user_id) order by r.n)
      filter (where r.n > pg*20 and r.n <= pg*20+20),'[]'::jsonb),
    count(*) filter (where r.n > pg*20+20)
    into rows, total from ranked r;
  return jsonb_build_object('rows',rows,'page',pg,'more',total > 0);
end $$;

-- A public profile by @handle: anybody search could show me, or somebody I
-- already have a link with.
create or replace function public.directory_profile(p_user uuid, p_handle text)
returns jsonb language plpgsql security definer set search_path=public,pg_temp as $$
declare d public.player_directory; rel text; together int; won_together int;
  theirs int; their_wins int;
begin
  perform public.directory_guard(p_user);
  perform public.directory_rate(p_user);
  select * into d from public.player_directory
   where handle_norm=public.directory_norm(regexp_replace(coalesce(p_handle,''),'^@',''));
  if d.user_id is null or d.user_id=p_user then raise exception 'NOT_ALLOWED'; end if;
  rel := public.directory_rel(p_user, d.user_id);
  if public.friends_blocked(p_user, d.user_id)
     or (rel='none' and not public.directory_visible(p_user, d.user_id)) then
    raise exception 'NOT_ALLOWED';
  end if;
  select count(*), count(*) filter (where m.won and o.won)
    into together, won_together
    from public.council_match_records m
    join public.council_match_records o on o.room_id=m.room_id and o.user_id=d.user_id
   where m.user_id=p_user;
  select count(*), count(*) filter (where won) into theirs, their_wins
    from public.council_match_records where user_id=d.user_id;
  return jsonb_build_object(
      'handle',d.handle,'name',d.display_name,'gender',d.gender,
      'level',public.directory_level(d.user_id),
      'state',public.directory_state(d.user_id),
      'rel',rel,'canAdd',public.directory_can_add(p_user,d.user_id),
      'matches',coalesce(theirs,0),'wins',coalesce(their_wins,0),
      'matchesTogether',coalesce(together,0),'wonTogether',coalesce(won_together,0),
      'since',to_char(d.created_at at time zone 'Africa/Cairo','YYYY-MM'))
    || case when rel<>'none' then jsonb_build_object('userId',d.user_id) else '{}'::jsonb end
    || public.public_cosmetics(d.user_id);
end $$;
revoke all on function public.directory_profile(uuid,text) from public, anon, authenticated;
grant execute on function public.directory_profile(uuid,text) to service_role;

-- Trigram indexes, when the extension can be had (it can on Supabase).
do $$
begin
  if exists (select 1 from pg_available_extensions where name='pg_trgm') then
    create extension if not exists pg_trgm with schema extensions;
    execute 'create index if not exists player_directory_name_trgm on public.player_directory
               using gin (name_norm extensions.gin_trgm_ops)';
    execute 'create index if not exists player_directory_handle_trgm on public.player_directory
               using gin (handle_norm extensions.gin_trgm_ops)';
  end if;
exception when others then
  raise notice 'trigram index skipped: %', sqlerrm;
end $$;
