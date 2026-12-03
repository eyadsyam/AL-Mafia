-- Ads, measured (AdMob, 2026-11-12..18): about 100 rooms a week, two matches
-- finished. Players spend their time on the menus and in a lobby waiting for
-- people, so the ad that waits for the end of a match almost never comes.
--
-- One more natural break: leaving a lobby whose match never started, after
-- waiting there at least `lobby_exit_after_seconds`, back to a menu. Same
-- unit, same global pacing (the day's ceiling, the gap, never after a
-- rewarded ad, never for a brand-new player, never with the Quiet Pass),
-- never inside a room. It travels inside `perMatch`, read only by builds that
-- know it; older builds see nothing new.
--
-- Additive: two columns and a wrapper, the pattern of every ads migration.

alter table public.economy_config
  add column if not exists lobby_exit_interstitial_enabled boolean not null default true,
  add column if not exists lobby_exit_after_seconds int not null default 45
    check (lobby_exit_after_seconds between 20 and 3600);

alter function public.economy_capabilities(uuid)
  rename to economy_capabilities_pre_lobby_exit;

create function public.economy_capabilities(p_user uuid)
returns jsonb language plpgsql stable security definer set search_path=public,pg_temp as $$
declare cfg public.economy_config; base jsonb; extra jsonb;
begin
  select * into cfg from public.economy_config;
  base := public.economy_capabilities_pre_lobby_exit(p_user);
  extra := jsonb_build_object(
    'lobbyExit', coalesce(cfg.lobby_exit_interstitial_enabled, false),
    'lobbyExitAfterSeconds', coalesce(cfg.lobby_exit_after_seconds, 45));
  if base->'interstitial' ? 'perMatch' then
    base := jsonb_set(base, '{interstitial,perMatch}',
      (base->'interstitial'->'perMatch') || extra);
  end if;
  if base->'ads'->'fullScreen' ? 'perMatch' then
    base := jsonb_set(base, '{ads,fullScreen,perMatch}',
      (base->'ads'->'fullScreen'->'perMatch') || extra);
  end if;
  return base;
end $$;

revoke all on function public.economy_capabilities_pre_lobby_exit(uuid) from public, anon, authenticated;
grant execute on function public.economy_capabilities_pre_lobby_exit(uuid) to service_role;
revoke all on function public.economy_capabilities(uuid) from public, anon, authenticated;
grant execute on function public.economy_capabilities(uuid) to service_role;
