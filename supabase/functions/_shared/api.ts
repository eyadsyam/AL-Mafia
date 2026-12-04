/**
 * The scaffolding every Edge Function shares: auth, the service-role client,
 * the response shapes, and the four checks doc 10 §10 requires on every call.
 *
 * ## The rule that shapes all of it
 *
 * *"Edge Functions validate phase and role on every call — never trust the
 * client's claim about the current phase."* And, more sharply (§1.3): the
 * client never decides anything secret and never learns anything it should not.
 *
 * So: the caller's identity comes from the **JWT**, never from the body. That
 * one decision is what makes O17 ("post a vote for someone else") unreachable
 * rather than merely validated — there is no field in any request that names
 * the actor, so there is nothing to forge.
 */

import {
  createClient,
  type SupabaseClient,
} from "jsr:@supabase/supabase-js@2";
import { AsyncLocalStorage } from "node:async_hooks";

export const CORS_HEADERS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Access-Control-Expose-Headers": "x-request-id",
};

/**
 * Observability (§7): every response carries the id of the request that
 * produced it, in the body and in `x-request-id`. It is minted per request by
 * [handler] and never derived from the caller, the room or the body, so it
 * correlates logs without identifying anybody.
 */
const requestScope = new AsyncLocalStorage<{ id: string }>();

/** The current request's id; a fresh one outside [handler] (tests, tools). */
export function currentRequestId(): string {
  return requestScope.getStore()?.id ?? crypto.randomUUID();
}

/** Latency buckets for the one log line per request. Coarse on purpose. */
export function latencyBucket(ms: number): string {
  if (ms < 100) return "<100ms";
  if (ms < 300) return "<300ms";
  if (ms < 1000) return "<1s";
  if (ms < 3000) return "<3s";
  return ">=3s";
}

function jsonHeaders(requestId: string): Record<string, string> {
  return {
    ...CORS_HEADERS,
    "Content-Type": "application/json",
    "x-request-id": requestId,
  };
}

export type ErrorCode =
  | "UNAUTHENTICATED"
  | "NOT_A_MEMBER"
  | "PHASE_CLOSED"
  | "WRONG_ROLE"
  | "NOT_ALIVE"
  | "SILENCED"
  | "NOT_HOST"
  | "ROOM_FULL"
  | "ROOM_FINISHED"
  | "ROOM_NOT_FOUND"
  | "ALREADY_JOINED"
  | "RATE_LIMITED"
  | "NEW_ROOMS_PAUSED"
  | "INSUFFICIENT_COINS"
  | "PURCHASE_REQUIRED"
  | "NOT_CONFIGURED"
  | "REBIND_LIMIT"
  | "SALES_DISABLED"
  | "ACCOUNT_NOT_RECOVERABLE"
  | "PACK_UNAVAILABLE"
  | "METHOD_UNAVAILABLE"
  | "ORDER_NOT_FOUND"
  | "ORDER_STATE"
  | "ORDER_OPEN"
  | "NOT_ADMIN"
  | "AMOUNT_MISMATCH"
  | "TRANSFER_ALREADY_USED"
  | "TOO_MANY_PENDING"
  | "DUPLICATE_PROOF"
  | "PROOF_REQUIRED"
  | "SENDER_REQUIRED"
  | "ALREADY_OWNED"
  | "FEATURE_OFF"
  | "STEP_ORDER"
  | "DAY_CHANGED"
  | "DAY_REQUIRED"
  | "IN_MATCH"
  | "DAILY_PAUSED"
  | "REWARD_NOT_ELIGIBLE"
  | "REWARD_NOT_SYNCED"
  | "REWARD_SCHEME_V2"
  | "ACCOUNT_MISMATCH"
  | "PRODUCT_UNKNOWN"
  | "ROOM_UNAVAILABLE"
  | "NAME_NOT_ALLOWED"
  | "ACCOUNT_RESTRICTED"
  | "REPORT_CLOSED"
  | "WITNESS_ONLY"
  | "STALE_REVISION"
  | "NOT_READY"
  | "SAME_PROTECT"
  | "SIGN_IN_REQUIRED"
  | "TOO_SHORT"
  | "HANDLE_LOCKED"
  | "ROUND_CLOSED"
  | "NEW_ROLES_DISABLED"
  | "NEW_ROLES_CLIENT_REQUIRED"
  | "GUARD_SELF_TARGET"
  | "GUARD_TARGET_NOT_LIVING"
  | "UNDERTAKER_TARGET_NOT_DEAD"
  | "guard_min_players"
  | "undertaker_min_players"
  | "godfather_min_players"
  | "new_roles_combo_min_players"
  | "one_guard_only"
  | "one_undertaker_only"
  | "one_godfather_only"
  | "godfather_needs_two_mafia"
  | "no_killer"
  | "RULES_NOT_ALLOWED_HERE"
  | "BAD_REQUEST";

export function ok(body: unknown = { ok: true }): Response {
  const requestId = currentRequestId();
  // Additive: an object body gains `requestId` unless it already answers with
  // the caller's own (a replayed mutation keeps the id it was made with).
  const payload = body !== null && typeof body === "object" && !Array.isArray(body)
    ? { requestId, ...(body as Record<string, unknown>) }
    : body;
  return new Response(JSON.stringify(payload), {
    status: 200,
    headers: jsonHeaders(requestId),
  });
}

/**
 * A refusal, with a code the client can act on.
 *
 * `PHASE_CLOSED` in particular is not an error the client should surface as
 * one: O7 and N16 both say the client force-resyncs from a snapshot and shows
 * the new phase. A generic 500 would put a red banner in front of a player
 * whose only mistake was tapping half a second late.
 */
export function fail(code: ErrorCode, message: string, status = 400): Response {
  const requestId = currentRequestId();
  return new Response(JSON.stringify({ error: code, message, requestId }), {
    status,
    headers: jsonHeaders(requestId),
  });
}

/**
 * The service-role client. Bypasses RLS, which is exactly why every function
 * that uses it re-checks membership, liveness, phase and role by hand.
 */
export function serviceClient(headers?: Record<string, string>): SupabaseClient {
  return createClient(
    Deno.env.get("SUPABASE_URL")!,
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
    { auth: { persistSession: false }, global: { headers } },
  );
}

/**
 * The caller's user id, taken from the verified JWT.
 *
 * **Never from the request body.** This is the whole of O17: a client can put
 * whatever it likes in a payload, and none of it reaches a `voter_id`.
 */
export async function callerId(req: Request): Promise<string | null> {
  const header = req.headers.get("Authorization");
  if (!header?.startsWith("Bearer ")) return null;

  const anon = createClient(
    Deno.env.get("SUPABASE_URL")!,
    Deno.env.get("SUPABASE_ANON_KEY")!,
    { global: { headers: { Authorization: header } }, auth: { persistSession: false } },
  );
  const { data, error } = await anon.auth.getUser();
  if (error || !data.user) return null;
  return data.user.id;
}

export interface Membership {
  roomId: string;
  userId: string;
  seat: number;
  role: string | null;
  alive: boolean;
  hostId: string;
  visibility: string;
  status: string;
  matchSeed: number;
  settings: Record<string, unknown>;
  phase: string;
  phaseNumber: number;
  phaseEndsAt: string | null;
}

/**
 * Loads the caller's membership, or null if they are not in the room.
 *
 * One call for the four things every handler needs to check, so that "did we
 * remember to validate?" is answered by whether the handler called this rather
 * than by reading four scattered `if`s.
 *
 * ## Why it is two queries and not one embed
 *
 * It was one: `room_players` with `rooms!inner(...)` **and**
 * `room_state:room_state!inner(...)` hung off the same select. PostgREST
 * refuses that, and every function in this directory calls this one, so the
 * whole server answered
 *
 *     PGRST200: Could not find a relationship between 'room_players' and
 *     'room_state' in the schema cache
 *
 * ...to every request. The embed looks reasonable and is not: PostgREST
 * resolves an embed across a foreign key *between the two tables*, and there
 * is none here. `room_players` and `room_state` are siblings — both point at
 * `rooms` — and PostgREST does not walk a relationship transitively.
 *
 * The repair is not a foreign key invented to satisfy the query planner. It is
 * to ask for the two things separately and in parallel: `rooms` really is
 * embedded through a real key, and `room_state` is a single row addressed by
 * its primary key. Two round trips inside the same region cost about what one
 * did, and neither of them depends on a relationship that does not exist.
 */
export async function loadMembership(
  db: SupabaseClient,
  roomId: string,
  userId: string,
): Promise<Membership | null> {
  const [player, phase] = await Promise.all([
    db
      .from("room_players")
      .select("seat, role, alive, kicked, rooms!inner(host_id, visibility, status, match_seed, settings)")
      .eq("room_id", roomId)
      .eq("user_id", userId)
      .maybeSingle(),
    db
      .from("room_state")
      .select("phase, phase_number, phase_ends_at")
      .eq("room_id", roomId)
      .maybeSingle(),
  ]);

  if (player.error) throw player.error;
  if (phase.error) throw phase.error;
  if (!player.data) return null;
  if (!phase.data) throw new Error("room state missing");

  // deno-lint-ignore no-explicit-any
  const data = player.data as any;
  // A removed seat keeps its row so the removal reaches the removed client
  // and the ban survives, but the row is not a membership: a kicked player
  // used to keep heartbeating (flipping its own status back to `connected`,
  // which also kept it out of `remove_player`'s three-minute silence) and
  // could still cast a ballot into the match it was banned from.
  if (data.kicked) return null;
  const room = data.rooms;
  // deno-lint-ignore no-explicit-any
  const state = phase.data as any;

  return {
    roomId,
    userId,
    seat: data.seat,
    role: data.role,
    alive: data.alive,
    hostId: room.host_id,
    visibility: room.visibility,
    status: room.status,
    matchSeed: room.match_seed,
    settings: room.settings ?? {},
    // A room with no state row is a room that has not been opened yet, which
    // is the lobby by definition.
    phase: state?.phase ?? "lobby",
    phaseNumber: state?.phase_number ?? 0,
    phaseEndsAt: state?.phase_ends_at ?? null,
  };
}

/**
 * An idempotency key, or null if the client sent something that is not one.
 *
 * `night_actions.action_id` and `votes.action_id` are `uuid` columns, so a key
 * of any other shape is refused by Postgres as `22P02` — and because the key
 * rides along on the row carrying the move, the *move* is refused with it. A
 * client that sends a malformed key has made a mistake about bookkeeping, not
 * about the game, and the game is what the request was for.
 *
 * Dropping the key costs nothing that matters: both tables are keyed on
 * (room, night|day, actor), so a retry overwrites its own row and O19 holds by
 * construction. The column exists to tell a *different* second action apart
 * from a replayed first one, which is a finer distinction than the one being
 * given up here.
 */
const UUID =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export function asUuid(value: unknown): string | null {
  return typeof value === "string" && UUID.test(value) ? value : null;
}

/** The night action a role is permitted to submit. Mirrors `RoleNightAction`. */
export function actionForRole(role: string | null): string | null {
  switch (role) {
    case "mafia":
    case "godfather":
      return "kill";
    case "silencer":
      return "silence";
    case "doctor":
      return "protect";
    case "detective":
      return "investigate";
    case "guard":
      return "guard";
    case "undertaker":
      return "undertake";
    case "citizen":
    case "elder":
    case "sniper":
      return "suspect";
    default:
      return null;
  }
}

/**
 * Room codes: six characters, no ambiguous glyphs (doc 10 §10).
 *
 * `I`/`1`, `O`/`0` and `Z`/`2` are the pairs people mistype when reading a code
 * aloud to a friend, which is the only way a code is ever transmitted.
 */
const CODE_ALPHABET = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";

export function generateCode(): string {
  const bytes = new Uint8Array(6);
  crypto.getRandomValues(bytes);
  let out = "";
  for (const b of bytes) out += CODE_ALPHABET[b % CODE_ALPHABET.length];
  return out;
}

/** A 32-bit match seed. Never leaves the server (doc 10 §10). */
export function newMatchSeed(): number {
  const bytes = new Uint32Array(1);
  crypto.getRandomValues(bytes);
  return bytes[0];
}

/** Wraps a handler with CORS, auth and a uniform failure shape. */
export function handler(
  fn: (req: Request, userId: string, db: SupabaseClient) => Promise<Response>,
): (req: Request) => Promise<Response> {
  return (req: Request) => {
    if (req.method === "OPTIONS") {
      return Promise.resolve(new Response("ok", { headers: CORS_HEADERS }));
    }
    return requestScope.run({ id: crypto.randomUUID() }, () => serve(req));
  };

  async function serve(req: Request): Promise<Response> {
    const started = Date.now();
    let response: Response;
    let result = "ok";
    const userId = await callerId(req);
    if (!userId) {
      response = fail("UNAUTHENTICATED", "no valid session", 401);
    } else {
      try {
        response = await fn(req, userId, serviceClient());
      } catch (e) {
        // A refusal the database raised on purpose (`raise exception
        // 'PHASE_CLOSED'`) is the caller's late tap, not the server's failure:
        // answered with its code, as `fail` would have, so the client resyncs
        // instead of showing «no connection» and retrying four times
        // (production 2026-11-18: record_speaking after the floor moved on).
        const refusal = raisedRefusal(e);
        if (refusal) {
          response = refusal();
        } else {
          // Never echo the exception: a stack trace from a function that
          // touched the role table is a leak of a different kind. Anything
          // else is the server's failure, not the caller's: a generic 500.
          result = "exception";
          response = fail("BAD_REQUEST", "request could not be completed", 500);
        }
      }
    }
    if (result === "ok" && response.status >= 400) result = `refused_${response.status}`;
    logRequest(new URL(req.url).pathname, result, Date.now() - started);
    return response;
  }
}

/**
 * The refusals SQL raises by name, with the status each function's own `fail`
 * uses for that code. Only an exact token counts: a message that merely
 * contains one (a constraint name, a stack) stays a 500.
 */
const RAISED_REFUSALS: Record<string, () => Response> = {
  PHASE_CLOSED: () => fail("PHASE_CLOSED", "refused", 400),
  NOT_FLOOR_HOLDER: () => fail("PHASE_CLOSED", "refused", 400),
  ROUND_CLOSED: () => fail("ROUND_CLOSED", "refused", 400),
  RULES_NOT_ALLOWED_HERE: () =>
    fail("RULES_NOT_ALLOWED_HERE", "This way is for private rooms only.", 403),
  NOT_A_MEMBER: () => fail("NOT_A_MEMBER", "refused", 403),
  NOT_HOST: () => fail("NOT_HOST", "refused", 403),
  NOT_ALIVE: () => fail("NOT_ALIVE", "refused", 403),
  WRONG_ROLE: () => fail("WRONG_ROLE", "refused", 403),
  SILENCED: () => fail("SILENCED", "refused", 403),
  ROOM_FULL: () => fail("ROOM_FULL", "refused", 409),
  ROOM_FINISHED: () => fail("ROOM_FINISHED", "refused", 403),
  ROOM_NOT_FOUND: () => fail("ROOM_NOT_FOUND", "refused", 404),
  ACCOUNT_RESTRICTED: () => fail("ACCOUNT_RESTRICTED", "refused", 403),
  NAME_NOT_ALLOWED: () => fail("NAME_NOT_ALLOWED", "refused", 400),
  RATE_LIMITED: () => fail("RATE_LIMITED", "refused", 429),
  NEW_ROOMS_PAUSED: () => fail("NEW_ROOMS_PAUSED", "refused", 503),
  STALE_REVISION: () => fail("STALE_REVISION", "refused", 409),
  NOT_READY: () => fail("NOT_READY", "refused", 409),
  SAME_PROTECT: () => fail("SAME_PROTECT", "refused", 400),
  INSUFFICIENT_COINS: () => fail("INSUFFICIENT_COINS", "refused", 400),
  BAD_REQUEST: () => fail("BAD_REQUEST", "refused", 400),
};

export function raisedRefusal(e: unknown): (() => Response) | null {
  const message = (e as { message?: unknown } | null)?.message;
  if (typeof message !== "string") return null;
  return RAISED_REFUSALS[message.trim()] ?? null;
}

/**
 * The one log line a request leaves: function, result class, latency bucket
 * and request id. Never a name, code, role, target, note, body or token; the
 * room is not logged at all (hashed correlation belongs to the metrics lane).
 */
export function requestLogLine(path: string, result: string, ms: number): string {
  const fn = path.split("/").filter((part) => /^[a-z_]+$/.test(part)).pop() ?? "unknown";
  return JSON.stringify({
    fn,
    result: /^(ok|exception|refused_\d{3})$/.test(result) ? result : "other",
    latency: latencyBucket(ms),
    requestId: currentRequestId(),
  });
}

function logRequest(path: string, result: string, ms: number): void {
  console.log(requestLogLine(path, result, ms));
}

// Keeping codes literal here lets the envelope audit exercise every refusal.
export const newRoleRefusals = {
  guard_min_players: () => fail("guard_min_players", "invalid new-role deck"),
  undertaker_min_players: () => fail("undertaker_min_players", "invalid new-role deck"),
  godfather_min_players: () => fail("godfather_min_players", "invalid new-role deck"),
  new_roles_combo_min_players: () => fail("new_roles_combo_min_players", "invalid new-role deck"),
  one_guard_only: () => fail("one_guard_only", "invalid new-role deck"),
  one_undertaker_only: () => fail("one_undertaker_only", "invalid new-role deck"),
  one_godfather_only: () => fail("one_godfather_only", "invalid new-role deck"),
  godfather_needs_two_mafia: () => fail("godfather_needs_two_mafia", "invalid new-role deck"),
  no_killer: () => fail("no_killer", "invalid new-role deck"),
  GUARD_SELF_TARGET: () => fail("GUARD_SELF_TARGET", "invalid target for this action"),
  GUARD_TARGET_NOT_LIVING: () => fail("GUARD_TARGET_NOT_LIVING", "invalid target for this action"),
  UNDERTAKER_TARGET_NOT_DEAD: () => fail("UNDERTAKER_TARGET_NOT_DEAD", "invalid target for this action"),
};
