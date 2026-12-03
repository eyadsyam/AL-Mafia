import type { Membership, serviceClient } from "./api.ts";

export type PhaseDatabase = ReturnType<typeof serviceClient>;

export type MatchPhase = Pick<
  Membership,
  "hostId" | "status" | "matchSeed" | "settings" | "phase" | "phaseNumber" | "phaseEndsAt"
>;

/** A second vote round or opening speaker can reuse the same phase and day. */
export function matchesPhase(
  row: { phase: string; phase_number: number; phase_ends_at: string | null } | null,
  expected: MatchPhase,
): boolean {
  return row !== null && row.phase === expected.phase &&
    row.phase_number === expected.phaseNumber &&
    row.phase_ends_at?.valueOf() === expected.phaseEndsAt?.valueOf();
}
