import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import { newRoleDeckIssue, newRoleTargetRefusal, privateReadAnswer } from '../functions/_shared/new_roles.ts';
import { table, phase, expire } from './edge_local_fixture.mjs';
import { resolveNightCore } from '../functions/_shared/night_core.ts';

const vectors = JSON.parse(readFileSync(new URL('./p4_roles_vectors.json', import.meta.url)));
for (const { name, roles, moves, deaths, saved } of vectors.night) {
  test(name, () => {
    const result = resolveNightCore({
      roster: roles.map((role, seat) => ({ user_id: String(seat), seat, role, alive: true })),
      actions: moves.map(([action, actor, target]) => ({
        action, actor_id: String(actor), target_id: String(target), used_bullet: false,
      })),
      matchSeed: 42, night: 1, settings: {},
      lockedSeatSet: new Set(), noSilenceSeatSet: new Set(),
    });
    assert.deepEqual(result.deathIds.map(Number), deaths);
    assert.equal(result.savedId === null ? null : Number(result.savedId), saved);
  });
}

for (const row of vectors.reads) {
  test(`private ${row.action}: ${row.toolsAnswer}, spent=${row.spent}`, () => {
    const masked = row.action === 'investigate' && !row.spent &&
      row.role === 'godfather' && row.toolsAnswer === row.role;
    assert.equal(privateReadAnswer(row.action, row.role, row.toolsAnswer, masked), row.answer);
  });
}

test('role minimums and legality are enforced on the deck and action paths', () => {
  assert.equal(newRoleDeckIssue(5, { guard: 1, mafia: 1 }), 'guard_min_players');
  assert.equal(newRoleDeckIssue(5, { undertaker: 1, mafia: 1 }), 'undertaker_min_players');
  assert.equal(newRoleDeckIssue(10, { godfather: 1, mafia: 1 }), 'godfather_min_players');
  assert.equal(newRoleDeckIssue(13, { guard: 1, undertaker: 1, godfather: 1, mafia: 1 }),
    'new_roles_combo_min_players');
  assert.equal(newRoleDeckIssue(14, { guard: 1, undertaker: 1, godfather: 1, mafia: 1 }), null);
  assert.equal(newRoleDeckIssue(11, { godfather: 1 }), 'godfather_needs_two_mafia');
  assert.equal(newRoleDeckIssue(11, { guard: 1, silencer: 1 }), 'no_killer');
  assert.equal(newRoleTargetRefusal('guard', true, true), 'GUARD_SELF_TARGET');
  assert.equal(newRoleTargetRefusal('guard', false, false), 'GUARD_TARGET_NOT_LIVING');
  assert.equal(newRoleTargetRefusal('undertake', true, false), 'UNDERTAKER_TARGET_NOT_DEAD');
  assert.equal(newRoleTargetRefusal('undertake', false, false), null);
});


test('edge rollout, night reads, Guard redirect, and build 23 compatibility', async () => {
  const t = await table(14, { start: false, allAccess: true, settings: { maxPlayers: 15 } });
  try {
    const { h, roomId } = t;
    const flags = { guardEnabled: true, undertakerEnabled: true, godfatherEnabled: true };
    const roles = { mafia: 1, godfather: 1, guard: 1, undertaker: 1, doctor: 1, detective: 1, citizen: 8 };
    const settings = (value) => h.call('room_settings', 'u0', { roomId, settings: value });
    const start = () => h.call('start_match', 'u0', { roomId, roles, client_build: 24 });
    assert.equal((await settings(flags)).json.error, 'NEW_ROLES_DISABLED');
    assert.equal((await start()).json.error, 'NEW_ROLES_DISABLED');
    await h.sql('update economy_config set new_roles_enabled=true');
    assert.equal((await settings(flags)).status, 200);
    assert.equal((await start()).json.error, 'NEW_ROLES_CLIENT_REQUIRED');
    for (const seat of await t.roster()) {
      const beat = await h.call('heartbeat', `u${seat.seat}`, { roomId, client_build: 24 });
      assert.equal(beat.status, 200, JSON.stringify(beat.json));
    }
    const started = await start();
    assert.equal(started.status, 200, JSON.stringify(started.json));
    const resume = await h.call('join_room', 'u0', { code: t.code, name: 'Host', client_build: 23 });
    assert.equal(resume.json.error, 'PHASE_CLOSED');

    const players = await t.roster();
    const seat = (role) => players.find(p => p.role === role).seat;
    const citizens = players.filter(p => p.role === 'citizen');
    const [corpse, ward, other] = citizens;
    await h.sql('update room_players set alive=false where room_id=$1 and seat=$2', [roomId, corpse.seat]);
    await phase(t, 'night');
    const act = (role, action, targetSeat) =>
      h.call('submit_night_action', `u${seat(role)}`, { roomId, action, targetSeat });
    assert.equal((await act('guard', 'guard', seat('guard'))).json.error, 'GUARD_SELF_TARGET');
    assert.equal((await act('guard', 'guard', corpse.seat)).json.error, 'GUARD_TARGET_NOT_LIVING');
    assert.equal((await act('undertaker', 'undertake', ward.seat)).json.error, 'UNDERTAKER_TARGET_NOT_DEAD');
    assert.equal((await act('undertaker', 'undertake', corpse.seat)).json.revealedRole, 'citizen');
    assert.equal((await act('detective', 'investigate', seat('godfather'))).json.revealedRole, 'citizen');
    assert.equal((await act('detective', 'investigate', seat('godfather'))).json.revealedRole, 'citizen');
    assert.equal((await act('godfather', 'kill', ward.seat)).status, 200);
    assert.equal((await act('mafia', 'kill', other.seat)).status, 200);
    assert.equal((await act('guard', 'guard', ward.seat)).status, 200);
    assert.equal((await act('doctor', 'protect', ward.seat)).status, 200);
    await expire(t);
    const resolved = await h.call('resolve_night', 'u0', { roomId });
    assert.equal(resolved.status, 200, JSON.stringify(resolved.json));
    assert.deepEqual(resolved.json.victimSeats, [seat('guard')]);
    assert.equal(resolved.json.someoneSavedUnnamed, false);
    assert.equal(JSON.stringify(resolved.json).includes('undertake'), false);
    await phase(t, 'night', 2);
    assert.equal((await act('detective', 'investigate', seat('godfather'))).json.revealedRole, 'godfather');
    assert.equal((await act('undertaker', 'undertake', seat('guard'))).json.revealedRole, 'guard');
  } finally {
    await t.close();
  }
});
