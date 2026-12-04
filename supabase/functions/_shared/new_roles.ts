export const newRoles = [
  { role: "guard", flag: "guardEnabled", minimum: 6, replaces: "citizen" },
  { role: "undertaker", flag: "undertakerEnabled", minimum: 6, replaces: "citizen" },
  { role: "godfather", flag: "godfatherEnabled", minimum: 11, replaces: "mafia" },
] as const;

type Counts = Record<string, number>;
type Settings = Record<string, unknown>;

export function wantsNewRoles(settings: Settings | null = {}, counts: Counts = {}): boolean {
  const stored = settings?.roleCounts as Counts | undefined;
  return newRoles.some(({ role, flag }) =>
    settings?.[flag] === true || (counts[role] ?? 0) > 0 || (stored?.[role] ?? 0) > 0
  );
}

export function newRoleDeckIssue(players: number, counts: Counts) {
  const mafia = (counts.mafia ?? 0) + (counts.silencer ?? 0) + (counts.godfather ?? 0);
  if (mafia > 0 && (counts.mafia ?? 0) + (counts.godfather ?? 0) === 0) return "no_killer";
  for (const { role, minimum } of newRoles) {
    const count = counts[role] ?? 0;
    if (count > 1) return `one_${role}_only` as const;
    if (count === 1 && players < minimum) return `${role}_min_players` as const;
  }
  if (counts.godfather && mafia < 2) return "godfather_needs_two_mafia";
  if (players < 14 && newRoles.every(({ role }) => counts[role] === 1)) {
    return "new_roles_combo_min_players";
  }
  return null;
}

export function newRoleTargetRefusal(action: string, alive: boolean, self: boolean) {
  if (action === "guard") {
    if (self) return "GUARD_SELF_TARGET";
    if (!alive) return "GUARD_TARGET_NOT_LIVING";
  }
  if (action === "undertake" && (alive || self)) return "UNDERTAKER_TARGET_NOT_DEAD";
  return null;
}

export function privateReadAnswer(
  action: string, role: string | null, toolsAnswer: string | null, masked: boolean,
): string | null {
  return action === "undertake" ? role : masked ? "citizen" : toolsAnswer;
}
