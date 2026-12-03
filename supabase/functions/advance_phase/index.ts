import { fail, handler, loadMembership } from "../_shared/api.ts";
import { applyExpiryDefaults } from "../_shared/phase_expiry.ts";

Deno.serve(handler(async (req, userId, db) => {
  const { roomId } = await req.json();
  if (!roomId) return fail("BAD_REQUEST", "roomId required");

  const me = await loadMembership(db, roomId, userId);
  if (!me) return fail("NOT_A_MEMBER", "you are not in that room", 403);
  if (me.status !== "playing") return fail("PHASE_CLOSED", "no match is running");
  return await applyExpiryDefaults(db, roomId, me);
}));
