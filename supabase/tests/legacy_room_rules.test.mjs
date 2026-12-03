import assert from 'node:assert/strict';
import test from 'node:test';
import { harness } from '../../tool/edge_harness/index.mjs';

// This suite also runs against the pre-P2a revision. Keep all requests in the
// shape sent before the rules picker existed.
test('1.7.0 room and deal refusal codes and successful replies', async () => {
  const h = await harness();
  try {
    for (const user of ['host', 'guest', 'third', 'fourth', 'fifth', 'stranger']) {
      await h.user(user);
    }
    const { roomId, code, seat } = (await h.call('create_room', 'host', {
      name: 'Host', settings: { maxPlayers: 5, speechSeconds: 45 },
    })).json;
    assert.equal(seat, 0);
    const roles = { mafia: 1, detective: 1, citizen: 3 };
    const refuse = async (name, user, body, status, error) => {
      const response = await h.call(name, user, body);
      assert.deepEqual([response.status, response.json.error], [status, error], JSON.stringify(body));
    };

    await refuse('create_room', 'host', {}, 400, 'BAD_REQUEST');
    await refuse('create_room', 'host', { name: 'Host', visibility: 'open' }, 400, 'BAD_REQUEST');
    await refuse('create_room', 'host', { name: 'Host', settings: { speechSeconds: 35 } }, 400, 'BAD_REQUEST');
    await refuse('room_settings', 'host', {}, 400, 'BAD_REQUEST');
    await refuse('room_settings', 'stranger', { roomId }, 403, 'NOT_A_MEMBER');
    await refuse('room_settings', 'host', { roomId, settings: { voice: 'on' } }, 400, 'BAD_REQUEST');
    await refuse('start_match', 'host', {}, 400, 'BAD_REQUEST');
    await refuse('start_match', 'host', { roomId }, 400, 'BAD_REQUEST');
    await refuse('start_match', 'host', { roomId: '00000000-0000-0000-0000-000000000000', roles }, 404, 'ROOM_NOT_FOUND');
    await refuse('start_match', 'host', { roomId, roles }, 400, 'BAD_REQUEST');

    for (const [index, user] of ['guest', 'third', 'fourth', 'fifth'].entries()) {
      const response = await h.call('join_room', user, { code, name: user });
      assert.equal(response.status, 200);
      assert.equal(response.json.roomId, roomId);
      assert.equal(response.json.seat, index + 1);
    }
    await refuse('join_room', 'stranger', { code, name: 'Stranger' }, 400, 'ROOM_FULL');
    await refuse('room_settings', 'guest', { roomId, settings: { voice: false } }, 403, 'NOT_HOST');
    await refuse('start_match', 'guest', { roomId, roles }, 400, 'NOT_HOST');
    await refuse('start_match', 'host', { roomId, roles: ['citizen'] }, 400, 'BAD_REQUEST');
    await refuse('start_match', 'host', { roomId, roles: { citizen: 5 } }, 400, 'BAD_REQUEST');
    await refuse('start_match', 'host', { roomId, roles: { mafia: 3, citizen: 2 } }, 400, 'BAD_REQUEST');
    await refuse('start_match', 'host', { roomId, roles: { mafia: 1, detective: 2, citizen: 2 } }, 400, 'BAD_REQUEST');
    await refuse('start_match', 'host', { roomId, roles: { mafia: 1, citizen: 2 } }, 400, 'BAD_REQUEST');
    const patch = await h.call('room_settings', 'host', { roomId, settings: { voice: false } });
    assert.equal(patch.status, 200);
    assert.equal(patch.json.changed, true);
    const started = await h.call('start_match', 'host', { roomId, roles });
    assert.equal(started.status, 200, JSON.stringify(started.json));
    assert.equal(started.json.started, true);
    assert.equal(started.json.playerCount, 5);
    await refuse('room_settings', 'host', { roomId, settings: { voice: true } }, 409, 'PHASE_CLOSED');
    await refuse('start_match', 'host', { roomId, roles }, 400, 'PHASE_CLOSED');
    const deal = (await h.sql('select role from room_players where room_id=$1', [roomId])).rows;
    assert.deepEqual(deal.map((p) => p.role).sort(), ['citizen', 'citizen', 'citizen', 'detective', 'mafia']);
  } finally {
    await h.close();
  }
});
