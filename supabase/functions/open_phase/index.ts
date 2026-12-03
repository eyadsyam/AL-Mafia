import { fail, handler, loadMembership } from "../_shared/api.ts";
import { openPhase } from "../_shared/phase_open.ts";

Deno.serve(handler(async (req, userId, db) => {
  const { roomId, phase: asked } = await req.json();
  if (!roomId || !asked) return fail("BAD_REQUEST", "roomId and phase required");

  const me = await loadMembership(db, roomId, userId);
  if (!me) return fail("NOT_A_MEMBER", "you are not in that room", 403);
  return await openPhase(db, roomId, me, asked, me);
}));
