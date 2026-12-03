import assert from 'node:assert/strict';
import test from 'node:test';
import { harness } from '../../tool/edge_harness/index.mjs';
import { phase, table } from './edge_local_fixture.mjs';

const clockHeaders = { 'x-sync-secret': 'local' };
const tick = (t) => t.h.call('room_clock', null, {}, clockHeaders);
const state = async (t) => (await t.h.sql(
  'select s.*, r.status from room_state s join rooms r on r.id=s.room_id where s.room_id=$1',
  [t.roomId],
)).rows[0];
const expire = (t) => t.h.sql(
  "update room_state set phase_ends_at=now()-interval '7 seconds' where room_id=$1",
  [t.roomId],
);
const clockMetric = async (t) => Number((await t.h.sql(
  "select coalesce(sum(total),0) as total from product_metric_daily where event='online_match' and prop='clock_advance'",
)).rows[0].total);

test('silent phones never have to open a phase, submit a move, or open the result', async () => {
  const t = await table(5, { roles: { mafia: 1, citizen: 4 } });
  try {
    let advances = 0;
    let ballots = 0;
    for (let i = 0; i < 60; i++) {
      const before = await state(t);
      if (before.phase === 'result') break;
      assert.ok(before.phase_ends_at, `untimed phase ${before.phase}`);
      await expire(t);
      const result = await tick(t);
      assert.equal(result.status, 200, JSON.stringify(result.json));
      assert.equal(result.json.advanced, 1, `clock stuck at ${before.phase}#${before.phase_number}`);
      advances++;
      if (before.phase === 'vote') ballots++;
    }
    const result = await state(t);
    assert.equal(result.phase, 'result');
    assert.equal(result.status, 'finished');
    assert.equal(result.public_data.outcome, 'mafia');
    assert.equal(result.public_data.standings.length, 5);
    assert.equal(ballots, 2);
    assert.equal(await clockMetric(t), advances);
    assert.equal((await tick(t)).json.due, 0);
    assert.deepEqual(await state(t), result);
  } finally {
    await t.close();
  }
});

test('only the scheduler may drive a phase after its full grace', async () => {
  const t = await table();
  try {
    const future = await state(t);
    for (const headers of [{}, { 'x-sync-secret': 'wrong' }]) {
      const response = await t.h.call('room_clock', 'u0', { roomId: t.roomId }, headers);
      assert.equal(response.status, 401);
    }
    assert.equal((await tick(t)).json.due, 0);
    assert.deepEqual(await state(t), future);

    await t.h.sql("update room_state set phase_ends_at=now()-interval '2 seconds' where room_id=$1", [t.roomId]);
    const inGrace = await state(t);
    assert.equal((await tick(t)).json.due, 0);
    assert.deepEqual(await state(t), inGrace);
    assert.equal(await clockMetric(t), 0);

    await expire(t);
    assert.equal((await t.h.call('room_clock', null, {})).status, 401);
    assert.equal((await tick(t)).json.advanced, 1);
    assert.equal((await state(t)).phase, 'night');
    assert.equal(await clockMetric(t), 1);
  } finally {
    await t.close();
  }
});

test('a decided verdict waits for its clock, then opens the result in a finished room', async () => {
  const t = await table(5, { roles: { mafia: 2, citizen: 3 } });
  try {
    await phase(t, 'vote');
    const roster = await t.roster();
    const target = roster.find((player) => player.role === 'citizen').seat;
    for (const player of roster.filter(({ seat }) => seat !== target)) {
      const res = await t.h.call('submit_vote', `u${player.seat}`, { roomId: t.roomId, targetSeat: target });
      assert.equal(res.status, 200);
    }
    const resolved = await t.h.call('resolve_vote', 'u0', { roomId: t.roomId });
    assert.equal(resolved.json.outcome, 'mafia');
    const verdict = await state(t);
    assert.equal(verdict.status, 'finished');
    assert.equal(verdict.phase, 'verdict');
    assert.equal((await tick(t)).json.due, 0);
    assert.deepEqual(await state(t), verdict);

    await expire(t);
    assert.equal((await tick(t)).json.advanced, 1);
    assert.equal((await state(t)).phase, 'result');
    assert.equal(await clockMetric(t), 1);
  } finally {
    await t.close();
  }
});

test('the service-only query takes the 50 oldest eligible rooms', async () => {
  const h = await harness();
  try {
    const host = await h.user('host');
    await h.sql(`
      with fixtures as (
        insert into rooms(code, host_id, status, match_seed)
        select 'PCLK' || chr(65 + n/8) || chr(65 + n%8), $1,
               case when n >= 52 then 'finished' else 'playing' end, n
        from generate_series(1, 54) n
        returning id, match_seed
      )
      insert into room_state (room_id, phase, phase_number, phase_ends_at, public_data)
      select id, case match_seed when 53 then 'result' else 'morning' end, 1,
             now() - (10 + match_seed) * interval '1 second',
             case when match_seed >= 53 then '{"outcome":"mafia"}'::jsonb else '{}'::jsonb end
      from fixtures
    `, [host]);
    const { rows } = await h.sql('select match_seed from public.room_clock_due(6)');
    // 54 is a decided morning, 53 is already at result, and 52 has no outcome.
    assert.deepEqual(rows.map(({ match_seed }) => Number(match_seed)),
      [54, ...Array.from({length: 49}, (_, i) => 51 - i)]);
    const { rows: [access] } = await h.sql(`
      select has_function_privilege('anon', 'public.room_clock_due(integer)', 'execute') as anon,
             has_function_privilege('authenticated', 'public.room_clock_due(integer)', 'execute') as authenticated,
             has_function_privilege('service_role', 'public.room_clock_due(integer)', 'execute') as service_role
    `);
    assert.deepEqual(access, { anon: false, authenticated: false, service_role: true });
  } finally {
    await h.close();
  }
});

test('two clock ticks and a phone advance the same opening speaker only once', async () => {
  const t = await table();
  try {
    await phase(t, 'opening');
    await t.h.sql("update room_state set public_data=public_data || '{\"openingSeat\":0}' where room_id=$1", [t.roomId]);
    // Load both handlers while the phase is still live.
    assert.equal((await tick(t)).json.due, 0);
    const early = await t.h.call('advance_phase', 'u0', { roomId: t.roomId });
    assert.equal(early.json.error, 'PHASE_CLOSED');
    await expire(t);

    const [first, second, phone] = await Promise.all([
      tick(t),
      tick(t),
      t.h.call('advance_phase', 'u0', { roomId: t.roomId }),
    ]);
    assert.equal(first.status, 200);
    assert.equal(second.status, 200);
    const clockWins = first.json.advanced + second.json.advanced;
    if (phone.status !== 200) assert.equal(phone.json.error, 'PHASE_CLOSED');
    assert.equal(clockWins + Number(phone.status === 200), 1);
    const after = await state(t);
    assert.equal(after.phase, 'opening');
    assert.equal(after.phase_number, 1);
    assert.equal(after.public_data.openingSeat, 1);
    assert.equal(await clockMetric(t), clockWins);
  } finally {
    await t.close();
  }
});
