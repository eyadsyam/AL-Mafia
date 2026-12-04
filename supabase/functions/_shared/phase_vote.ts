/**
 * `resolve_vote` — tally, ties, elimination, win check (doc 10 §5).
 *
 * D3's bound is the important part: **at most one revote**. A revote narrows
 * the ballot to exactly the seats that tied, so a table that split once tends
 * to split again, and an unbounded loop is a real hang for a real table. The
 * second tie stands and nobody is eliminated.
 */
import { fail, ok } from "./api.ts";
import { deadlineFor } from "./phases.ts";
import { voteFingerprint } from "./vote_fingerprint.ts";
import { resolveBallotCore } from "./ballot_core.ts";
import { wantsNewRoles } from "./new_roles.ts";
import { isMafiaTeam } from "./teams.ts";
import { silencedSeatOf } from "./silence.ts";
import { voteComplete } from "./phase_guards.ts";
import {
  lastWordOf,
  loadToolUses,
} from "./tools.ts";

import { type MatchPhase, type PhaseDatabase, matchesPhase } from "./phase_snapshot.ts";

export async function resolveVote(
  db: PhaseDatabase,
  roomId: string,
  me: MatchPhase,
  userId?: string,
): Promise<Response> {
  // See resolve_night: an archived room's commit is refused anyway.
  if (me.status !== "playing") return fail("PHASE_CLOSED", "no match is running");
  if (me.phase !== "vote") return fail("PHASE_CLOSED", "not the ballot");
  // Any member may request resolution, but the server clock or a complete
  // eligible ballot is the gate. A host cannot end voting for the table.
  const expired = !!me.phaseEndsAt && new Date(me.phaseEndsAt) <= new Date();

  const day = me.phaseNumber;
  const retryRevoteRefunds = async () => {
    try {
      const { error } = await db.rpc("retry_revote_refunds", { p_room: roomId });
      if (error) throw error;
    } catch (error) {
      console.error("revote refund pending retry", error);
    }
  };

  // A refused commit is one of two things: the ballot already closed (or a
  // revote opened a new round, which is the same thing for this caller), or a
  // ballot landed after the tally and the fingerprint no longer matches. This
  // tells them apart so the second case is counted again, not abandoned — and
  // only the second: a driver that tallied round one never gets to close
  // round two by "retrying".
  const stillOpen = async (round: number) => {
    const { data: again, error } = await db.from("room_state")
      .select("phase, phase_number, public_data").eq("room_id", roomId).maybeSingle();
    if (error) throw error;
    const revoteNow = (again?.public_data as Record<string, unknown> | null)
      ?.revote as Record<string, unknown> | null | undefined;
    return !!again && again.phase === "vote" && again.phase_number === day &&
      Number(revoteNow?.round ?? 1) === round;
  };

  // Bounded: a driver must not sit on a request forever, and a table where a
  // ballot lands between every tally and its commit settles within a round or two.
  for (let attempt = 0; attempt < 3; attempt++) {
    const { data: players, error: playersError } = await db
      .from("room_players")
      .select("user_id, seat, alive, role")
      .eq("room_id", roomId)
      .order("seat");
    if (playersError) throw playersError;
    const roster = players ?? [];

    // The round is the room's (`revote.round`), never inferred from the ballots
    // cast: a revote nobody has voted in yet is still round two, and resolving
    // it as round one would count the ballot that tied a second time.
    const { data: state, error: stateError } = await db.from("room_state")
      .select("phase, phase_number, phase_ends_at, public_data").eq("room_id", roomId).maybeSingle();
    if (stateError) throw stateError;
    if (!userId && !matchesPhase(state, me)) {
      return fail("PHASE_CLOSED", "the room has already moved on");
    }
    const revoteState = (state?.public_data as Record<string, unknown> | null)
      ?.revote as Record<string, unknown> | null | undefined;
    const decidedOutcome = (state?.public_data as Record<string, unknown> | null)?.outcome;
    const revealedElderSeats = ((state?.public_data as Record<string, unknown> | null)
      ?.elderRevealedSeats as number[] | undefined) ?? [];
    const round = Number(revoteState?.round ?? 1);
    // «أدوات القعدة»: one read per request.
    const toolUses = await loadToolUses(db, roomId);

    const { data: cast, error: castError } = await db
      .from("votes")
      .select("voter_id, target_id, round")
      .eq("room_id", roomId)
      .eq("day", day)
      .eq("round", round);
    if (castError) throw castError;
    if (!expired) {
      const silencedSeat = silencedSeatOf(state?.public_data);
      if (!voteComplete(roster, cast ?? [], silencedSeat)) {
        return fail("PHASE_CLOSED", "the ballot is still running");
      }
    }
    await retryRevoteRefunds();

    // See `resolve_night`: the ballots this outcome counts, for the commit to
    // check against the ballots the room holds when it locks the row.
    const fingerprint = voteFingerprint(cast ?? [], roster, toolUses, day);
    const { eliminatedId, eliminatedSeat, eliminatedRole, tiedSeats, revote,
      publicTally, boughtRevoteWorked, outcome, revoteBought } = resolveBallotCore({
      roster, cast: cast ?? [], round,
      revoteState: revoteState as { round?: number; tiedSeats?: unknown } | null,
      toolUses, day, revealedElderSeats, decidedOutcome, settings: me.settings,
    });

    if (revote) {
      // A revote narrows the ballot to exactly the tied seats and opens another
      // round. Merged, never replaced: the day's archives outlive the ballot.
      const { data: committed, error } = await db.rpc("commit_vote_resolution", {
        p_room: roomId, p_phase: "vote", p_number: day, p_round: round,
        p_victim: null, p_saved_seat: null, p_archive: {},
        p_patch: {
          lastVote: { tally: publicTally, tiedSeats, eliminatedSeat: null },
          revote: { round: round + 1, tiedSeats },
        },
        p_next: "vote", p_deadline: deadlineFor("vote", me.settings),
        p_fingerprint: fingerprint,
        p_refund_revote: revoteBought && !boughtRevoteWorked,
      });
      if (error) throw error;
      if (committed) {
        if (revoteBought && !boughtRevoteWorked) await retryRevoteRefunds();
        return ok({ tie: true, tiedSeats, round: round + 1 });
      }
      if (!(await stillOpen(round))) return fail("PHASE_CLOSED", "ballot already resolved");
      continue;
    }

    // RL15 — the eliminated player's last word, if he bought one: the table is
    // told (`lastVote.lastWord`) even when this ballot ends the match. A floor
    // grant exists only if another day can follow.
    const lastWord = lastWordOf(toolUses, day, eliminatedSeat);

    const { data: committed, error } = await db.rpc("commit_vote_resolution", {
      p_room: roomId, p_phase: "vote", p_number: day, p_round: round,
      p_victim: eliminatedId, p_saved_seat: null, p_archive: {},
      p_next: "verdict", p_deadline: deadlineFor("verdict", me.settings),
      p_fingerprint: fingerprint,
      p_refund_revote: revoteBought && !boughtRevoteWorked,
      p_patch: {
        lastVote: {
          tally: publicTally,
          eliminatedSeat,
          // D11 — a day elimination is public by design (FR-019). This is the
          // one place in the schema where a role legitimately reaches the table,
          // and it is why the reveal is never skipped.
          eliminatedRole,
          tiedSeats,
          ...(lastWord ? { lastWord } : {}),
        },
        ...(lastWord && !outcome ? { lastWordFloor: { ...lastWord, day } } : {}),
        // The confrontation's public archive of day eliminations (C12, C14):
        // who went out and whether the card shown was the Mafia's.
        ...(eliminatedSeat !== null
          ? {
            dayResults: {
              ...(((state?.public_data as Record<string, unknown> | null)
                ?.dayResults as Record<string, unknown> | undefined) ?? {}),
              [String(day)]: {
                seat: eliminatedSeat,
                mafia: isMafiaTeam(eliminatedRole),
              },
            },
          }
          : {}),
        outcome,
        ...(outcome && wantsNewRoles(me.settings) ? { outcomeReason: null } : {}),
        // The next night starts clean; the archives are not in this list and so
        // survive (see `clearedFor`).
        ...(outcome
          ? {}
          : {
            morning: null,
            confrontation: null,
            confrontationSilent: null,
            revote: null,
          }),
      },
    });

    if (error) throw error;
    if (committed) {
      if (revoteBought && !boughtRevoteWorked) await retryRevoteRefunds();
      return ok({
        eliminatedSeat,
        eliminatedRole,
        tally: publicTally,
        outcome,
        ...(lastWord ? { lastWord } : {}),
      });
    }
    if (!(await stillOpen(round))) return fail("PHASE_CLOSED", "ballot already resolved");
  }
  return fail("PHASE_CLOSED", "the ballot is still being resolved");
}
