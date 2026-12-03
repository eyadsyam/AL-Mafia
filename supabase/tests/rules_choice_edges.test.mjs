import assert from 'node:assert/strict';
import test from 'node:test';
import { harness } from '../../tool/edge_harness/index.mjs';

const rules = {
  preset: 'custom',
  roleCounts: { mafia: 1, citizen: 4 },
  speechSeconds: 90,
  discussionSeconds: 420,
  pressureCurveEnabled: true,
  revealNightVictimRole: true,
  openingRoundEnabled: false,
  midDiscussionConfrontation: true,
};

test('an old-shaped client joins, inherits the room, plays and finishes with stored rules', async () => {
  const h = await harness();
  try {
    const ids = new Map();
    for (let i = 0; i < 6; i++) ids.set(await h.user(`old${i}`), `old${i}`);
    async function call(name, user, body) {
      const result = await h.call(name, user, body);
      assert.equal(result.status, 200, `${name}: ${JSON.stringify(result.json)}`);
      return result.json;
    }
    const { roomId, code } = await call('create_room', 'old0', { name: 'Host' });
    await call('room_settings', 'old0', { roomId, settings: rules });
    const read = async () => (await h.sql(
      'select host_id, settings from rooms where id=$1', [roomId],
    )).rows[0];
    const chosen = await read();
    for (let i = 1; i < 6; i++) {
      await call('join_room', `old${i}`, { code, name: `Player ${i}` });
    }
    await call('leave_room', 'old0', { roomId });
    const handed = await read();
    assert.equal(ids.get(handed.host_id), 'old1');
    assert.deepEqual(handed.settings, chosen.settings);
    assert.equal(handed.settings.midDiscussionConfrontation, undefined);

    const started = await call('start_match', 'old1', {
      roomId,
      roles: { mafia: 1, doctor: 1, detective: 1, citizen: 2 },
      settings: { speechSeconds: 30, discussionSeconds: 180 },
    });
    assert.equal(started.playerCount, 5);
    const roster = (await h.sql(
      'select user_id, seat, role from room_players where room_id=$1 order by seat',
      [roomId],
    )).rows;
    assert.deepEqual(roster.map((p) => p.role).sort(), ['citizen', 'citizen', 'citizen', 'citizen', 'mafia']);
    for (const player of roster) await call('saw_role', ids.get(player.user_id), { roomId });
    await call('open_phase', 'old1', { roomId, phase: 'night' });

    const mafia = roster.find((p) => p.role === 'mafia');
    const victim = roster.find((p) => p.role === 'citizen' && ids.get(p.user_id) !== 'old1');
    await call('submit_night_action', ids.get(mafia.user_id), {
      roomId, action: 'kill', targetSeat: victim.seat,
    });
    const morning = await call('resolve_night', 'old1', { roomId });
    assert.deepEqual(morning.victimRoles, { [victim.seat]: victim.role });
    const persisted = (await h.sql(
      'select public_data from room_state where room_id=$1', [roomId],
    )).rows[0].public_data;
    assert.deepEqual(persisted.morning.victimRoles, morning.victimRoles);

    const now = Date.now();
    const discussion = await call('open_phase', 'old1', { roomId, phase: 'discuss' });
    const seconds = (Date.parse(discussion.phaseEndsAt) - now) / 1000;
    assert.ok(seconds >= 119 && seconds <= 125, `four living seats: ${seconds}s`);
    const floor = await call('claim_floor', 'old1', { roomId });
    assert.equal(floor.granted, true);
    const speaker = (await h.sql(
      'select extract(epoch from speaker_until - now())::float as seconds from room_state where room_id=$1',
      [roomId],
    )).rows[0];
    assert.ok(speaker.seconds >= 28 && speaker.seconds <= 31, `speaking turn: ${speaker.seconds}s`);

    await call('open_phase', 'old1', { roomId, phase: 'vote' });
    for (const voter of roster.filter((p) => p.role !== 'mafia' && p !== victim)) {
      await call('submit_vote', ids.get(voter.user_id), { roomId, targetSeat: mafia.seat });
    }
    await call('resolve_vote', 'old1', { roomId });
    await call('open_phase', 'old1', { roomId, phase: 'result' });
    const result = (await h.sql(
      'select phase, public_data from room_state where room_id=$1', [roomId],
    )).rows[0];
    assert.equal(result.phase, 'result');
    assert.equal(result.public_data.outcome, 'town');
  } finally {
    await h.close();
  }
});

test('rules persist as a private profile preference and public and queue rooms refuse custom', async () => {
  const h = await harness();
  try {
    const host = await h.user('host');
    await h.user('other');
    const saved = await h.call('create_room', 'host', { name: 'Host', settings: rules });
    assert.equal(saved.status, 200, JSON.stringify(saved.json));
    const prefs = async () => (await h.sql(
      'select last_room_rules from council_preferences where user_id=$1', [host],
    )).rows[0].last_room_rules;
    assert.deepEqual((await prefs()).roleCounts, rules.roleCounts);

    const read = async (id) => (await h.sql('select settings from rooms where id=$1', [id])).rows[0].settings;
    const inherited = await h.call('create_room', 'host', { name: 'Host' });
    assert.equal(inherited.status, 200, JSON.stringify(inherited.json));
    assert.deepEqual((await read(inherited.json.roomId)).roleCounts, rules.roleCounts);
    const explicit = await h.call('create_room', 'host', { name: 'Host', settings: {} });
    assert.equal(explicit.status, 200);
    assert.equal((await read(explicit.json.roomId)).preset, undefined);

    const forbidden = await h.call('create_room', 'host', {
      name: 'Host', visibility: 'public', settings: rules,
    });
    assert.equal(forbidden.status, 403);
    assert.equal(forbidden.json.error, 'RULES_NOT_ALLOWED_HERE');
    const publicDefault = await h.call('create_room', 'host', { name: 'Host', visibility: 'public' });
    assert.equal(publicDefault.status, 200);
    assert.equal((await read(publicDefault.json.roomId)).preset, 'classic');
    assert.equal((await prefs()).preset, 'custom');
    const publicPatch = await h.call('room_settings', 'host', {
      roomId: publicDefault.json.roomId, settings: rules,
    });
    assert.equal(publicPatch.json.error, 'RULES_NOT_ALLOWED_HERE');

    for (const preset of ['fast', 'classic', 'brutal']) {
      const ready = await h.call('room_settings', 'host', {
        roomId: publicDefault.json.roomId, settings: { preset },
      });
      assert.equal(ready.status, 200, JSON.stringify(ready.json));
      assert.equal((await read(publicDefault.json.roomId)).preset, preset);
    }

    const preserved = await h.call('create_room', 'host', { name: 'Host' });
    assert.equal(preserved.status, 200);
    assert.equal((await read(preserved.json.roomId)).preset, 'brutal');
    const storedCustom = await h.call('create_room', 'other', { name: 'Other', settings: rules });
    assert.equal(storedCustom.status, 200);
    const makePublic = await h.call('room_settings', 'other', {
      roomId: storedCustom.json.roomId, visibility: 'public',
    });
    assert.equal(makePublic.json.error, 'RULES_NOT_ALLOWED_HERE');
    await assert.rejects(
      h.sql("update rooms set visibility='public' where id=$1", [storedCustom.json.roomId]),
      /RULES_NOT_ALLOWED_HERE/,
    );
  } finally {
    await h.close();
  }
});

test('a queue room accepts a ready preset and retains its queue restrictions', async () => {
  const h = await harness();
  try {
    const queued = [];
    for (let i = 0; i < 5; i++) {
      const id = await h.user(`queue${i}`);
      queued.push(id);
      await h.sql("insert into match_queue(user_id,name,gender) values($1,$2,'unspecified')",
        [id, `Player ${i}`]);
    }
    const { rows: [seating] } = await h.sql('select queue_make_room($1::uuid[]) as count', [queued]);
    assert.equal(seating.count, 5);
    const { rows: [queue] } = await h.sql(
      "select id,settings from rooms where host_id=$1 and settings->>'autoStart'='true'",
      [queued[0]],
    );
    assert.equal(queue.settings.preset, undefined);
    const refused = await h.call('room_settings', 'queue0', {
      roomId: queue.id, visibility: 'private', settings: rules,
    });
    assert.equal(refused.status, 403);
    assert.equal(refused.json.error, 'RULES_NOT_ALLOWED_HERE');
    const selected = await h.call('room_settings', 'queue0', {
      roomId: queue.id, settings: { preset: 'fast' },
    });
    assert.equal(selected.status, 200, JSON.stringify(selected.json));
    const started = await h.call('start_match', 'queue0', { roomId: queue.id });
    assert.equal(started.status, 200, JSON.stringify(started.json));
    const deal = (await h.sql('select role from room_players where room_id=$1', [queue.id])).rows;
    assert.deepEqual(deal.map((p) => p.role).sort(), ['citizen', 'citizen', 'citizen', 'detective', 'mafia']);
  } finally {
    await h.close();
  }
});
