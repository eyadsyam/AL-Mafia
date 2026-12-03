import { fail, ok, raisedRefusal, serviceClient } from "../_shared/api.ts";
import { generateConfrontation } from "../_shared/phase_confrontation.ts";
import { applyExpiryDefaults } from "../_shared/phase_expiry.ts";
import { resolveNight } from "../_shared/phase_night.ts";
import { openPhase } from "../_shared/phase_open.ts";
import type { MatchPhase, PhaseDatabase } from "../_shared/phase_snapshot.ts";
import { resolveVote } from "../_shared/phase_vote.ts";
import { sameSecret } from "../_shared/same_secret.ts";

// MafiaTiming.onlineDriveGrace (4 s) plus 2 s, independent of seating order.
const GRACE_SECONDS = 6;
const CONCURRENT_ROOMS = 5;

interface DueRoom {
  room_id: string;
  host_id: string;
  status: string;
  match_seed: number;
  settings: Record<string, unknown>;
  phase: string;
  phase_number: number;
  phase_ends_at: string;
}

/** Returns true only when this request won the existing phase guard. */
async function advanceRoom(db: PhaseDatabase, row: DueRoom): Promise<boolean> {
  const roomId = row.room_id;
  const phase: MatchPhase = {
    hostId: row.host_id,
    status: row.status,
    matchSeed: row.match_seed,
    settings: row.settings,
    phase: row.phase,
    phaseNumber: row.phase_number,
    phaseEndsAt: row.phase_ends_at,
  };

  try {
    if (phase.status === "finished") {
      return await committed(await openPhase(db, roomId, phase, "result"));
    }

    const defaults = await applyExpiryDefaults(db, roomId, phase, true);
    const body = await defaults.json();
    if (!defaults.ok) {
      if (body.error === "PHASE_CLOSED") return false;
      throw new Error("expiry refused");
    }
    if (body.applied === "result-opened") return true;

    // Phones make these follow-up calls after applying expiry defaults.
    switch (phase.phase) {
      case "night":
        return await committed(await resolveNight(db, roomId, phase));
      case "vote":
        return await committed(await resolveVote(db, roomId, phase));
      case "reveal":
      case "verdict":
        return await committed(await openPhase(db, roomId, phase, "night"));
      case "defense":
        return await committed(await openPhase(db, roomId, phase, "vote"));
      case "morning":
        if (body.applied === null) {
          return await committed(await generateConfrontation(db, roomId, phase));
        }
    }
    return body.applied !== null;
  } catch (error) {
    const refusal = raisedRefusal(error)?.();
    if (refusal && (await refusal.json()).error === "PHASE_CLOSED") return false;
    throw error;
  }
}

async function committed(response: Response): Promise<boolean> {
  if (response.ok) return true;
  if ((await response.json()).error === "PHASE_CLOSED") return false;
  throw new Error("phase transition refused");
}

Deno.serve(async (req) => {
  const secret = Deno.env.get("PLAY_SYNC_SECRET");
  if (!secret || !sameSecret(req.headers.get("x-sync-secret") ?? "", secret)) {
    return fail("UNAUTHENTICATED", "invalid scheduler credentials", 401);
  }
  if (req.method !== "POST") return fail("BAD_REQUEST", "use POST", 405);

  try {
    // The database counts the winning write in its transaction. This fixed
    // header is created here after authentication and is never forwarded from callers.
    const db = serviceClient({ "x-room-clock": "1" });
    const { data, error } = await db.rpc("room_clock_due", {
      p_grace_seconds: GRACE_SECONDS,
    });
    if (error) throw error;

    const due = (data ?? []) as DueRoom[];
    let advanced = 0;
    let failed = 0;
    for (let offset = 0; offset < due.length; offset += CONCURRENT_ROOMS) {
      const results = await Promise.allSettled(
        due.slice(offset, offset + CONCURRENT_ROOMS).map((row) => advanceRoom(db, row)),
      );
      for (const result of results) {
        if (result.status === "rejected") failed++;
        else if (result.value) advanced++;
      }
    }
    if (failed > 0) {
      console.error(`room_clock failed for ${failed} of ${due.length} due rooms`);
      return fail("BAD_REQUEST", "room clock sweep incomplete", 500);
    }
    return ok({ due: due.length, advanced });
  } catch (_error) {
    console.error("room_clock sweep failed");
    return fail("BAD_REQUEST", "room clock sweep failed", 500);
  }
});
