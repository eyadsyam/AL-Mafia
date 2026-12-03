import { fail, handler, loadMembership } from "../_shared/api.ts";
import { generateConfrontation } from "../_shared/phase_confrontation.ts";

Deno.serve(handler(async (req, userId, db) => {
  const { roomId } = await req.json();
  if (!roomId) return fail("BAD_REQUEST", "roomId required");

  const me = await loadMembership(db, roomId, userId);
  if (!me) return fail("NOT_A_MEMBER", "you are not in that room", 403);
  return await generateConfrontation(db, roomId, me, userId);
}));
