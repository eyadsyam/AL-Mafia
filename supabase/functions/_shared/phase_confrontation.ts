/**
 * `generate_confrontation` — runs `selectConfrontation` over server-held
 * history and publishes the result (doc 10 §5).
 *
 * The client renders what this returns and never runs the generator itself: it
 * does not have the history and must not have the seed. The Dart generator is
 * the reference implementation and what offline mode plays on; the golden
 * vectors keep the two in step.
 *
 * It is the way a morning ends from day two onward, so it is bound by the same
 * rules as `open_phase`: only from the morning, by the host — or by anyone
 * once the morning's own clock has run out, because a match must not stop
 * for one phone that went to sleep — and as one compare-and-set on the phase,
 * day and deadline this caller read. Two drivers asking in the same instant
 * publish one confrontation, not two.
 */
import { fail, ok } from "./api.ts";
import { buildHistory } from "./history.ts";
import { deadlineFor } from "./phases.ts";
import { selectConfrontation } from "./confrontation.ts";

import { type MatchPhase, type PhaseDatabase } from "./phase_snapshot.ts";

export async function generateConfrontation(
  db: PhaseDatabase,
  roomId: string,
  me: MatchPhase,
  userId?: string,
): Promise<Response> {
  if (me.phase !== "morning") {
    return fail("PHASE_CLOSED", "the day opens from the morning");
  }
  const expired = !!me.phaseEndsAt && new Date(me.phaseEndsAt) <= new Date();
  if (me.hostId !== userId && !expired) {
    return fail("NOT_HOST", "the host advances the day", 403);
  }

  const { data: room, error: roomError } = await db.from("room_state")
    .select("public_data").eq("room_id", roomId).maybeSingle();
  if (roomError) throw roomError;
  if ((room?.public_data as Record<string, unknown> | null)?.outcome) {
    return fail("PHASE_CLOSED", "the match has ended");
  }
  const history = await buildHistory(db, roomId);
  // Today's silenced seat, as this morning announced it to the table.
  const morning = (room?.public_data as Record<string, unknown> | null)
    ?.morning as { silencedSeat?: number | null } | null | undefined;
  const enabled = me.settings.preset === undefined ||
    (me.phaseNumber > 1 && me.settings.confrontationEnabled !== false);
  const confrontation = enabled ? selectConfrontation({
    history,
    dayNumber: me.phaseNumber,
    matchSeed: me.matchSeed,
    silencedSeat: morning?.silencedSeat ?? null,
    settings: {
      whisperEnabled: me.settings.whisperEnabled !== false,
      survivorConfrontationEnabled:
        me.settings.survivorConfrontationEnabled === true,
    },
  }) : null;

  const phase = confrontation ? "confront" : "discuss";

  const { data: moved, error } = await db.rpc("commit_confrontation", {
    p_room: roomId,
    p_number: me.phaseNumber,
    p_expected_deadline: me.phaseEndsAt,
    p_confrontation: confrontation,
    p_next: phase,
    p_deadline: deadlineFor(phase, me.settings, history.alive.length),
  });
  if (error) throw error;
  if (!moved) return fail("PHASE_CLOSED", "the day has already opened");

  return ok({ confrontation });
}
