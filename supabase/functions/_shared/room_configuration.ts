/** Room-level cosmetic slots and the codes each accepts ("classic" = none). */
export const cosmeticChoices: Record<string, string[]> = {
  presentationPack: ["classic", "pack_midnight_manor", "pack_old_town", "pack_moonlit_archive"],
  narratorPack: ["classic", "narrator_storyteller", "narrator_keeper", "narrator_noir"],
};
import { newRoles } from "./new_roles.ts";
import { applyRulesChoice } from "./rules_choice.ts";
/** Public lobby configuration. Shared by creation and host edits. */
export interface RoomConfiguration {
  visibility?: unknown;
  title?: unknown;
  settings?: Record<string, unknown>;
  [field: string]: unknown;
}

const BOUGHT_ROLE_FLAGS: Record<string, string> = {
  silencer: "silencerEnabled",
  elder: "elderEnabled",
  sniper: "sniperEnabled",
};

/**
 * A bought role switched on in the room is what the host wants when the table
 * can take it. A table too small for it deals without it, so the match's own
 * flag follows the deal. The other way (a role dealt with its flag off) is still
 * refused by `start_match`.
 */
export function flagsFollowDeal(
  settings: Record<string, unknown>,
  counts: Record<string, number>,
): Record<string, unknown> {
  const out = { ...settings };
  for (const [role, flag] of Object.entries(BOUGHT_ROLE_FLAGS)) {
    if ((counts[role] ?? 0) === 0 && out[flag] === true) out[flag] = false;
  }
  return out;
}

export function roomConfiguration(body: Record<string, unknown>, current: Record<string, unknown> = {}): RoomConfiguration {
  const patch: RoomConfiguration = {};
  if (body.visibility !== undefined) {
    if (!["private", "public"].includes(String(body.visibility))) throw new Error("invalid visibility");
    patch.visibility = body.visibility;
  }
  if (body.title !== undefined) {
    if (body.title !== null && typeof body.title !== "string") throw new Error("invalid title");
    patch.title = String(body.title ?? "").trim().slice(0, 40) || null;
  }
  if (body.settings !== undefined) {
    if (!body.settings || typeof body.settings !== "object" || Array.isArray(body.settings)) throw new Error("invalid settings");
    const incoming = body.settings as Record<string, unknown>;
    const settings = { ...current };
    if (incoming.preset !== undefined) {
      if (incoming.preset !== current.preset && incoming.roleCounts === undefined) {
        delete settings.roleCounts;
      }
      settings.preset = incoming.preset;
    }
    if (incoming.roleCounts !== undefined) settings.roleCounts = incoming.roleCounts;
    // A switch edit on a stored choice changes the deck atomically. The
    // ready preset can derive its new split at deal time. A private custom
    // choice keeps its explicit count and swaps just the requested seats.
    if (incoming.roleCounts === undefined && settings.roleCounts !== undefined &&
        newRoles.some(({ flag }) => incoming[flag] !== undefined && incoming[flag] !== current[flag])) {
      if (settings.preset === "custom") {
        const counts = { ...(settings.roleCounts as Record<string, number>) };
        for (const { role, flag, replaces } of newRoles) {
          if (incoming[flag] === undefined) continue;
          const next = Number(incoming[flag] === true);
          const taken = next - (counts[role] ?? 0);
          if (!taken) continue;
          counts[role] = next;
          counts[replaces] = (counts[replaces] ?? 0) - taken;
        }
        settings.roleCounts = counts;
      } else {
        delete settings.roleCounts;
      }
    }
    const numbers: Record<string, number[]> = {
      maxPlayers: [5, 8, 10, 15], speechSeconds: [30, 45, 60, 90], discussionSeconds: [120, 180, 300, 420],
      confrontationSeconds: [30, 45, 60],
    };
    for (const [key, allowed] of Object.entries(numbers)) {
      if (incoming[key] === undefined) continue;
      if (typeof incoming[key] !== "number" || !allowed.includes(incoming[key] as number)) throw new Error(`${key} must be one of ${allowed.join(", ")}`);
      settings[key] = incoming[key];
    }
    for (const key of ["voice", "muteAllAtNight", "openVoting", "traceEnabled", "confrontationEnabled", "whisperEnabled",
      "abstainAllowed", "openingRoundEnabled", "survivorConfrontationEnabled", "bulletsEnabled", "quietNightEnabled", "selfProtectEnabled",
      "silencerEnabled", "elderEnabled", "sniperEnabled", ...newRoles.map(({ flag }) => flag),
      "revealNightVictimRole", "pressureCurveEnabled",
      // Doc 09 §7, default off: whisper texts shown to the room after the match.
      "revealWhisperContent"]) {
      if (incoming[key] === undefined) continue;
      if (typeof incoming[key] !== "boolean") throw new Error(`invalid ${key}`);
      settings[key] = incoming[key];
    }
    for (const [key, allowed] of Object.entries({discussionMode: ["structured", "free"], dayTieRule: ["noElimination", "revote"]})) {
      if (incoming[key] === undefined) continue;
      if (settings.preset !== undefined && typeof incoming[key] !== "string") {
        throw new Error(`invalid ${key}`);
      }
      if (!allowed.includes(String(incoming[key]))) throw new Error(`invalid ${key}`);
      settings[key] = incoming[key];
    }
    // Presentation only (docs/CLAUDE-UX-ECONOMY-NEXT.md §89): the host's owned
    // pack dresses the room for everybody. Ownership is checked by the caller
    // (ensureCosmeticAccess) when a value is set; the engine never reads these.
    for (const [key, allowed] of Object.entries(cosmeticChoices)) {
      if (incoming[key] === undefined) continue;
      if (!allowed.includes(String(incoming[key]))) throw new Error(`invalid ${key}`);
      settings[key] = incoming[key];
    }
    if (incoming.scenarioCode !== undefined) {
      if (!["classic", "shadows"].includes(String(incoming.scenarioCode))) {
        throw new Error("invalid scenarioCode");
      }
      settings.scenarioCode = incoming.scenarioCode;
      if (incoming.scenarioCode === "shadows" && settings.preset === undefined) {
        Object.assign(settings, {
          discussionMode: "structured", openVoting: false,
          traceEnabled: true, confrontationEnabled: true,
          whisperEnabled: true, muteAllAtNight: true,
          speechSeconds: 45, discussionSeconds: 300,
        });
      }
    }
    patch.settings = applyRulesChoice(settings);
  }
  return patch;
}
