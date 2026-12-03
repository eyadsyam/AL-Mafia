-- Contract for 20261119002600_ads_lobby_exit. Rolled back.
begin;

do $$
declare u uuid := gen_random_uuid(); caps jsonb; was jsonb;
begin
  insert into auth.users(id,email,email_confirmed_at,is_anonymous) values(u,null,null,true);
  was := public.economy_capabilities_pre_lobby_exit(u);

  update public.economy_config set lobby_exit_interstitial_enabled=true, lobby_exit_after_seconds=45;
  caps := public.economy_capabilities(u);
  if was->'interstitial' ? 'perMatch' then
    assert caps->'interstitial'->'perMatch'->>'lobbyExit'='true', caps::text;
    assert (caps->'interstitial'->'perMatch'->>'lobbyExitAfterSeconds')::int=45, caps::text;
    assert caps->'ads'->'fullScreen'->'perMatch'->>'lobbyExit'='true', caps::text;
    -- Everything else is the answer it was.
    assert (caps #- '{interstitial,perMatch,lobbyExit}' #- '{interstitial,perMatch,lobbyExitAfterSeconds}'
                 #- '{ads,fullScreen,perMatch,lobbyExit}' #- '{ads,fullScreen,perMatch,lobbyExitAfterSeconds}')
           = was, 'other keys changed';
  else
    -- Interstitials off for this account: nothing new is added.
    assert caps = was, caps::text;
  end if;

  update public.economy_config set lobby_exit_interstitial_enabled=false;
  caps := public.economy_capabilities(u);
  assert coalesce(caps->'interstitial'->'perMatch'->>'lobbyExit','false')='false', caps::text;

  begin
    update public.economy_config set lobby_exit_after_seconds=5;
    assert false, 'a 5 s lobby accepted';
  exception when check_violation then null;
  end;
  raise notice 'ads_lobby_exit PASS';
end $$;

rollback;
