import type { PhaseDatabase } from "./phase_snapshot.ts";

type Clock = "discussion" | "speech";

// Mirrors Dart PressureCurve. The only match input is the public living count.
const bands = [
  { from: 9, discussion: 300, speech: 45 },
  { from: 7, discussion: 240, speech: 45 },
  { from: 5, discussion: 180, speech: 30 },
  { from: 4, discussion: 120, speech: 30 },
  { from: 0, discussion: 90, speech: 20 },
];

export function pressureSeconds(
  clock: Clock,
  settings: Record<string, unknown>,
  living?: number,
): number {
  const configured = clock === "discussion"
    ? Number(settings.discussionSeconds ?? 300)
    : Number(settings.speechSeconds ?? 60);
  if (settings.pressureCurveEnabled !== true || living === undefined) return configured;
  const band = bands.find(({ from }) => living >= from) ?? bands[bands.length - 1];
  return Math.min(configured, band[clock]);
}

export async function pressureLivingCount(
  db: PhaseDatabase,
  roomId: string,
  settings: Record<string, unknown>,
): Promise<number | undefined> {
  if (settings.pressureCurveEnabled !== true) return undefined;
  const { data, error } = await db.from("room_players").select("seat")
    .eq("room_id", roomId).eq("alive", true).eq("kicked", false);
  if (error) throw error;
  return (data ?? []).length;
}
