import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import { harness } from '../../tool/edge_harness/index.mjs';

const vectors = JSON.parse(readFileSync(new URL('./four_player_vectors.json', import.meta.url)));
const names = ['host', 'guest', 'third', 'fourth'];
const fourDeck = { mafia: 1, doctor: 1, citizen: 2 };

test('the flag and every seated build gate the fixed online deal', async () => {
  const h = await harness();
  try {
    for (const name of names) await h.user(name);
    const { roomId, code } = (await h.call('create_room', 'host', {
      name: 'Host', visibility: 'public', settings: { preset: 'classic' },
    })).json;
    assert.ok(roomId);
    const beat = (name, build) => h.call('heartbeat', name, { roomId, client_build: build });
    assert.equal((await beat('host', 24)).status, 200);
    for (const name of names.slice(1)) {
      const joined = await h.call('join_room', name, {
        code, name, ...(name === 'fourth' ? {} : { client_build: 24 }),
      });
      assert.equal(joined.status, 200);
      assert.equal(joined.json.roomId, roomId);
    }
    const start = (body = {}) => h.call('start_match', 'host', {
      roomId, roles: fourDeck, client_build: 24, ...body,
    });
    const refusesFour = async (body) => {
      const refusal = await start(body);
      assert.deepEqual([refusal.status, refusal.json.error, refusal.json.message],
        [400, 'BAD_REQUEST', 'at least five players']);
    };
    const minimum = async () => (await h.sql(
      'select min_players from public_room_listing_v3((select host_id from rooms where id=$1)) where code=$2',
      [roomId, code],
    )).rows[0].min_players;

    await refusesFour();
    await h.sql('update operations_control set four_player_enabled=true where singleton');
    assert.equal(await minimum(), 5);
    await refusesFour();
    assert.equal((await beat('fourth', 23)).status, 200);
    await refusesFour();
    assert.equal((await beat('fourth', 24)).status, 200);
    assert.equal(await minimum(), 4);
    assert.equal((await beat('guest', undefined)).status, 200);
    await refusesFour();
    assert.equal((await beat('guest', 24)).status, 200);
    await refusesFour({ client_build: undefined });
    // The deal rechecks all builds even after the Edge Function has read them.
    const stale = await h.sql(`select apply_match_deal(id,host_id,
      array['mafia','doctor','sniper','citizen'],settings,now()) as applied from rooms where id=$1`, [roomId]);
    assert.equal(stale.rows[0].applied, false);
    await h.sql('update rooms set match_seed=$2 where id=$1', [roomId, vectors.seed]);
    await h.sql('update economy_config set lobby_ready_enabled=true where id=true');
    const notReady = await start();
    assert.deepEqual([notReady.status, notReady.json.error], [409, 'NOT_READY']);
    await h.sql('update room_players set lobby_ready=true where room_id=$1', [roomId]);
    const started = await start({ roles: { mafia: 1, doctor: 1, detective: 1, citizen: 1 } });
    assert.deepEqual([started.status, started.json.started, started.json.playerCount], [200, true, 4]);
    const roster = await h.sql('select user_id, seat, role from room_players where room_id=$1 order by seat', [roomId]);
    assert.deepEqual(roster.rows.map((p) => p.role), vectors.deal);
    const { rows: [reveal] } = await h.sql('select public_data from room_state where room_id=$1', [roomId]);
    assert.deepEqual(reveal.public_data, { playerCount: 4, rosterSeats: [0, 1, 2, 3] });
    const rules = await h.sql('select settings from rooms where id=$1', [roomId]);
    assert.equal(rules.rows[0].settings.fourPlayerOnline, true);
    assert.deepEqual(rules.rows[0].settings.roleCounts, fourDeck);
    const legacyResume = await h.call('join_room', 'fourth', { code, name: 'Fourth' });
    assert.deepEqual([legacyResume.status, legacyResume.json.error], [400, 'PHASE_CLOSED']);

    // A strike calls the same authoritative win check as a live absence.
    // Select a host other than the struck seat, including the empty-mask case.
    for (const [mask, winner] of vectors.winByLivingSeatMask.entries()) {
      const struck = roster.rows.find((p) => !(mask & (1 << p.seat)));
      if (!struck) continue; // A full deal was already observed with no outcome.
      const host = roster.rows.find((p) => p.seat !== struck.seat).user_id;
      await h.sql('update rooms set host_id=$2 where id=$1', [roomId, host]);
      await h.sql("update room_state set public_data=public_data-'outcome' where room_id=$1", [roomId]);
      await h.sql('update room_players set alive=(($2::int & (1 << seat))<>0 or seat=$3), connected=false where room_id=$1',
        [roomId, mask, struck.seat]);
      const { rows: [{ result }] } = await h.sql('select strike_absent_member($1,$2,$3) as result',
        [roomId, host, struck.seat]);
      assert.equal(result.outcome, winner, `living seat mask ${mask}`);
    }
  } finally {
    await h.close();
  }
});
