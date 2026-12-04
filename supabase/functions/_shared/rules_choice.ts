import { newRoleDeckIssue, newRoles } from "./new_roles.ts";

type Settings = Record<string, unknown>;
type RoleCounts = Record<string, number>;
type ReadyPreset = "fast" | "classic" | "brutal";
type Preset = ReadyPreset | "custom";

const roles = ["mafia", "silencer", "doctor", "detective", "elder", "sniper", "citizen", ...newRoles.map(({ role }) => role)];

// The online fields from MatchSettings.defaults(). Legacy rooms without a
// preset keep the defaults already applied by the individual handlers.
const ruleDefaults: Settings = {
  speechSeconds: 60, discussionSeconds: 300, confrontationSeconds: 45,
  discussionMode: "structured", dayTieRule: "noElimination",
  abstainAllowed: false, openVoting: false, traceEnabled: true,
  confrontationEnabled: true, whisperEnabled: false, revealWhisperContent: false,
  openingRoundEnabled: false, survivorConfrontationEnabled: false,
  bulletsEnabled: true, quietNightEnabled: true, selfProtectEnabled: true,
  silencerEnabled: false, elderEnabled: false, sniperEnabled: false,
  pressureCurveEnabled: true, revealNightVictimRole: false,
};

export function presetCounts(preset: ReadyPreset, players: number): RoleCounts {
  const minimum = preset === "brutal" ? 8 : 5;
  if (players < minimum || players > 15) throw new Error("preset unavailable");
  const mafia = players <= 6 ? 1 : players <= 14 ? 2 : 3;
  const doctor = preset !== "brutal" && players >= 7;
  return {
    mafia, detective: 1, ...(doctor ? { doctor: 1 } : {}),
    citizen: players - mafia - 1 - Number(doctor),
  };
}

function readySettings(preset: ReadyPreset): Settings {
  const fast = preset === "fast";
  const brutal = preset === "brutal";
  return {
    ...ruleDefaults,
    speechSeconds: preset === "classic" ? 45 : 30,
    discussionSeconds: fast ? 180 : brutal ? 120 : 300,
    whisperEnabled: !brutal,
    bulletsEnabled: !fast,
    pressureCurveEnabled: !fast,
    revealNightVictimRole: fast,
  };
}

function readCounts(input: unknown): RoleCounts {
  if (!input || typeof input !== "object" || Array.isArray(input)) {
    throw new Error("invalid role counts");
  }
  const counts: RoleCounts = {};
  for (const [role, count] of Object.entries(input)) {
    if (!roles.includes(role) || !Number.isInteger(count) || count < 0 || count > 15) {
      throw new Error("invalid role counts");
    }
    counts[role] = count;
  }
  return counts;
}

function customCounts(counts: RoleCounts, players: number, settings: Settings) {
  const issue = newRoleDeckIssue(players, counts);
  if (issue) throw new Error(issue);
  const mafia = (counts.mafia ?? 0) + (counts.silencer ?? 0) + (counts.godfather ?? 0);
  if (players < 5 || players > 15 || mafia < 1 || mafia * 2 >= players ||
      (counts.detective ?? 0) > 1 ||
      ((counts.silencer ?? 0) > 0 && mafia < 2)) {
    throw new Error("invalid custom deck");
  }
  for (const [role, flag, minimum] of [
    ["silencer", "silencerEnabled", 5],
    ["elder", "elderEnabled", 6],
    ["sniper", "sniperEnabled", 7],
    ...newRoles.map(({ role, flag, minimum }) => [role, flag, minimum] as const),
  ] as const) {
    const count = counts[role] ?? 0;
    if (count !== Number(settings[flag] === true) || (count > 0 && players < minimum)) {
      throw new Error("invalid special role setup");
    }
  }
}

/** The room wire format mirrors RulesChoice.toJson. A ready way may leave its
 * deck unsized in a lobby until the roster fills. */
export function applyRulesChoice(settings: Settings): Settings {
  const { preset, roleCounts } = settings;
  if (preset === undefined) {
    if (roleCounts !== undefined) throw new Error("role counts require a preset");
    return settings;
  }
  if (preset !== "fast" && preset !== "classic" && preset !== "brutal" && preset !== "custom") {
    throw new Error("invalid preset");
  }
  // P2a decision (2026-12-03): midDiscussionConfrontation is offline-only.
  const configured = preset === "custom"
    ? { ...ruleDefaults, ...settings }
    : { ...settings, ...readySettings(preset) };
  if (roleCounts === undefined && preset !== "custom") return configured;
  const counts = readCounts(roleCounts);
  const players = Object.values(counts).reduce((total, count) => total + count, 0);
  if (preset === "custom") {
    customCounts(counts, players, configured);
  } else {
    const expected = withNewRoles(presetCounts(preset, players), configured);
    if (roles.some((role) => (counts[role] ?? 0) !== (expected[role] ?? 0))) {
      throw new Error("role counts do not match the preset");
    }
  }
  if (players > Number(configured.maxPlayers ?? 10)) {
    if (configured.maxPlayers !== undefined) throw new Error("deck exceeds room capacity");
    configured.maxPlayers = 15;
  }
  return { ...configured, roleCounts: counts };
}

/** Deck authority for a rules-enabled lobby. */
export function storedDeal(settings: Settings, players: number): RoleCounts {
  const preset = settings.preset as Preset;
  if (settings.roleCounts !== undefined) return readCounts(settings.roleCounts);
  if (preset === "custom") throw new Error("missing custom deck");
  return withNewRoles(presetCounts(preset, players), settings);
}

function withNewRoles(counts: RoleCounts, settings: Settings): RoleCounts {
  for (const { role, flag, replaces } of newRoles) {
    if (settings[flag] !== true) continue;
    if ((counts[replaces] ?? 0) < 1) throw new Error("invalid special role setup");
    counts[replaces]--;
    counts[role] = 1;
  }
  const issue = newRoleDeckIssue(Object.values(counts).reduce((a, b) => a + b, 0), counts);
  if (issue) throw new Error(issue);
  return counts;
}
