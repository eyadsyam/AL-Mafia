/**
 * `start_match` — assigns roles from the room's seed (doc 10 §5).
 *
 * **Returns nothing about roles.** Each client then asks `my_team` for its
 * own, which is the only route by which a role leaves the database: no client
 * role holds a column privilege for `room_players.role`, so there is no view
 * and no PostgREST request that could return it. The whole point of putting
 * the deal here is that no client ever holds the table.
 */
import { fail, handler, newRoleRefusals, ok } from "../_shared/api.ts";
import { FOUR_PLAYER_MIN_BUILD, readClientBuild } from "../_shared/client_build.ts";
import { flagsFollowDeal, roomConfiguration } from "../_shared/room_configuration.ts";
import { deadlineFor } from "../_shared/phases.ts";
import { ensureRoleAccess, ensureScenarioAccess } from "../_shared/purchase_access.ts";
import { newRoleDeckIssue, newRoles, wantsNewRoles } from "../_shared/new_roles.ts";
import { storedDeal } from "../_shared/rules_choice.ts";

/** The four-player Dart deal uses this same xorshift32 and card order. */
function shuffle<T>(items: T[], seed: number): T[] {
  const out = [...items];
  let state = seed >>> 0;
  for (let i = out.length - 1; i > 0; i--) {
    // xorshift32, written down for the same reason the tie-break is: an
    // unspecified PRNG cannot be reproduced by a reviewer or a second runtime.
    state ^= state << 13; state >>>= 0;
    state ^= state >>> 17;
    state ^= state << 5;  state >>>= 0;
    const j = state % (i + 1);
    [out[i], out[j]] = [out[j], out[i]];
  }
  return out;
}

Deno.serve(handler(async (req, userId, db) => {
  const { roomId, roles, settings, client_build } = await req.json();
  const supportsFour = (readClientBuild(client_build) ?? 0) >= FOUR_PLAYER_MIN_BUILD;
  if (!roomId || (!roles && (typeof roomId !== "string" ||
    !/^[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i.test(roomId)))) {
    return fail("BAD_REQUEST", "roomId and roles required");
  }

  const { data: room, error: roomError } = await db
    .from("rooms")
    .select("id, host_id, status, match_seed, settings")
    .eq("id", roomId)
    .maybeSingle();
  if (roomError) throw roomError;
  const usesRules = room?.settings?.preset !== undefined;
  if (!usesRules && !roles && (!supportsFour || !room)) {
    return fail("BAD_REQUEST", "roomId and roles required");
  }
  if (!room) return fail("ROOM_NOT_FOUND", "no such room", 404);
  if (room.host_id !== userId) return fail("NOT_HOST", "only the host may start");
  if (room.status !== "lobby") return fail("PHASE_CLOSED", "already started");

  const { data: players, error: playersError } = await db
    .from("room_players")
    .select("user_id, seat")
    .eq("room_id", roomId)
    .eq("kicked", false)
    .order("seat");
  if (playersError) throw playersError;
  const roster = players ?? [];

  // S1/S2/S4/S5, server-side. The client shows a friendlier version of each of
  // these at setup; this is the one that decides.
  const fourPlayer = roster.length === 4 && supportsFour;
  if (fourPlayer) {
    const { data: minimum, error } = await db.rpc("room_min_players", { p_room: roomId });
    if (error) throw error;
    if (minimum !== 4) return fail("BAD_REQUEST", "at least five players");
  } else {
    if (!usesRules && !roles) return fail("BAD_REQUEST", "roomId and roles required");
    if (roster.length < 5) return fail("BAD_REQUEST", "at least five players");
  }
  if (usesRules && roster.length > 15) return fail("BAD_REQUEST", "at most fifteen players");
  const requestedNewRoles = wantsNewRoles(room.settings, roles ?? {}) || wantsNewRoles(settings);
  if (requestedNewRoles) {
    const { data: enabled, error } = await db.rpc("new_roles_available");
    if (error) throw error;
    if (!enabled) return fail("NEW_ROLES_DISABLED", "these roles are currently unavailable", 403);
    const requested = Object.fromEntries(newRoles.map(({ role, flag }) =>
      [role, Number(room.settings?.[flag] === true || settings?.[flag] === true || (roles?.[role] ?? 0) > 0)]));
    // Minimums precede compatibility and replacement, including the four-seat path.
    const issue = newRoleDeckIssue(roster.length, { mafia: 1, ...requested });
    if (issue) return newRoleRefusals[issue]();
  }
  let counts = roles as Record<string, number>;
  if (fourPlayer) {
    counts = { mafia: 1, doctor: 1, citizen: 2 };
  } else if (usesRules) {
    try { counts = storedDeal(room.settings, roster.length); }
    catch { return fail("BAD_REQUEST", "invalid role counts"); }
  }
  if (!counts || Array.isArray(counts) || typeof counts !== "object" ||
      Object.entries(counts).some(([role, n]) => !["mafia", "silencer", "doctor", "detective", "elder", "sniper", "citizen", ...newRoles.map((r) => r.role)].includes(role) || !Number.isInteger(n) || n < 0 || n > 15)) {
    return fail("BAD_REQUEST", "invalid role counts");
  }
  let effectiveSettings;
  try {
    if (usesRules) {
      effectiveSettings = roomConfiguration({ settings: room.settings }, room.settings).settings;
    } else {
      // Legacy start payloads supply the deck and may supply match settings.
      const { preset: _preset, roleCounts: _roleCounts, ...legacySettings } =
        settings && typeof settings === "object" ? settings : {};
      effectiveSettings = roomConfiguration({settings: {
        ...legacySettings, ...(room.settings ?? {}),
      }}).settings;
    }
  } catch { return fail("BAD_REQUEST", "invalid match settings"); }
  effectiveSettings = flagsFollowDeal(effectiveSettings ?? {}, counts);
  if (!await ensureScenarioAccess(db, userId, effectiveSettings)) {
    return fail("PURCHASE_REQUIRED", "scenario is not owned", 403);
  }
  // A bought role is switched on only by a host who owns it, whether the flag
  // came from the stored room settings or from this request body.
  if (!await ensureRoleAccess(db, userId, effectiveSettings)) {
    return fail("PURCHASE_REQUIRED", "role is not owned", 403);
  }
  const total = Object.values(counts).reduce((a, b) => a + b, 0);
  if (total !== roster.length) return fail("BAD_REQUEST", "roles must sum to the roster");
  // One Detective per match, never more (owner, 2026-10-01).
  if ((counts.detective ?? 0) > 1) return fail("BAD_REQUEST", "one detective at most");
  if (requestedNewRoles) {
    const issue = newRoleDeckIssue(roster.length, counts);
    if (issue) return newRoleRefusals[issue]();
    if (newRoles.some(({ role, flag }) => (counts[role] ?? 0) !== Number(effectiveSettings?.[flag] === true))) {
      return fail("BAD_REQUEST", "new role counts must match the settings");
    }
  }
  const mafia = (counts.mafia ?? 0) + (counts.silencer ?? 0) + (counts.godfather ?? 0);
  if (mafia < 1) return fail("BAD_REQUEST", "at least one mafia");
  if (mafia * 2 >= roster.length) return fail("BAD_REQUEST", "mafia may not reach parity at the start");
  if ((counts.silencer ?? 0) > 1 ||
      ((counts.silencer ?? 0) === 1 && mafia < 2) ||
      ((counts.silencer ?? 0) === 1) !== (effectiveSettings?.silencerEnabled === true)) {
    return fail("BAD_REQUEST", "invalid silencer setup");
  }
  if ((counts.elder ?? 0) > 1 ||
      ((counts.elder ?? 0) === 1) !== (effectiveSettings?.elderEnabled === true) ||
      ((counts.elder ?? 0) === 1 && roster.length < 6)) {
    return fail("BAD_REQUEST", "invalid elder setup");
  }
  if ((counts.sniper ?? 0) > 1 ||
      ((counts.sniper ?? 0) === 1) !== (effectiveSettings?.sniperEnabled === true) ||
      ((counts.sniper ?? 0) === 1 && roster.length < 7)) {
    return fail("BAD_REQUEST", "invalid sniper setup");
  }

  const deck: string[] = [];
  for (const [role, n] of Object.entries(counts)) {
    for (let i = 0; i < n; i++) deck.push(role);
  }
  const dealt = shuffle(deck, room.match_seed);

  // One database transaction. Previously these were N+2 independent writes
  // whose errors were ignored; one failed player update could open `reveal`
  // with no role for that guest. The RPC either deals everybody and opens the
  // phase, or rolls the whole attempt back so the host can retry safely.
  const { data: applied, error: applyError } = await db.rpc(
    "apply_checked_match_deal",
    {
      p_room_id: roomId,
      p_host_id: userId,
      p_roles: dealt,
      p_settings: effectiveSettings,
      p_expected_settings: usesRules || fourPlayer || requestedNewRoles ? room.settings : null,
      p_expected_roster: usesRules || fourPlayer || requestedNewRoles ? roster.map((player) => player.user_id) : null,
      // The deal runs on a clock like every other phase (doc 10 s8.2). Without
      // one it was the single phase a room could be stranded in for good.
      p_phase_ends_at: deadlineFor("reveal", effectiveSettings ?? {}),
    },
  );
  if (applyError) {
    if (String(applyError.message ?? "").includes("NOT_READY")) {
      return fail("NOT_READY", "the lobby is not ready", 409);
    }
    if (String(applyError.message).includes("NEW_ROLES_DISABLED")) {
      return fail("NEW_ROLES_DISABLED", "these roles are currently unavailable", 403);
    }
    if (String(applyError.message).includes("NEW_ROLES_CLIENT_REQUIRED")) {
      return fail("NEW_ROLES_CLIENT_REQUIRED", "update the app on every seat to use these roles", 409);
    }
    return fail("BAD_REQUEST", "match could not be started", 500);
  }
  // A clean "no" from the deal is a race, not a fault: somebody joined or left
  // between the roster read above and the locked deal, or the room has
  // already started. Nothing was written; the host reads the room and asks
  // again.
  if (applied !== true) {
    return fail("STALE_REVISION", "the room changed; try again", 409);
  }

  // Deliberately nothing about roles in the response.
  return ok({ started: true, playerCount: roster.length });
}));
