import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import { nightVictimRoles } from '../functions/_shared/night_rules.ts';
import { durationFor } from '../functions/_shared/phases.ts';
import { floorSecondsFor } from '../functions/_shared/voice.ts';
import { roomConfiguration } from '../functions/_shared/room_configuration.ts';
import { presetCounts } from '../functions/_shared/rules_choice.ts';

const vectors = JSON.parse(readFileSync(new URL('./rules_choice_vectors.json', import.meta.url)));

test('pressure clocks, morning roles and custom validation match the Dart fixtures', () => {
  for (const vector of vectors.pressure) {
    const settings = {
      speechSeconds: vector.speech,
      discussionSeconds: vector.discussion,
      pressureCurveEnabled: vector.enabled,
    };
    assert.deepEqual([
      floorSecondsFor('discuss', settings, vector.living),
      durationFor('discuss', settings, vector.living),
    ], vector.expected, JSON.stringify(vector));
  }
  const roster = vectors.roster.map((player) => ({ ...player, user_id: String(player.seat) }));
  for (const vector of vectors.reveal) {
    assert.deepEqual(
      nightVictimRoles(vector.enabled, new Set(vector.deaths.map(String)), roster),
      vector.expected,
    );
  }
  for (const { valid, ...choice } of vectors.custom) {
    const apply = () => roomConfiguration({ settings: { preset: 'custom', ...choice } });
    if (valid) assert.deepEqual(apply().settings.roleCounts, choice.roleCounts);
    else assert.throws(apply, undefined, JSON.stringify(choice));
  }
});

test('ready choices derive settings and decks and ignore mid-discussion online', () => {
  for (const [preset, speech, discussion] of [
    ['fast', 30, 180], ['classic', 45, 300], ['brutal', 30, 120],
  ]) {
    const counts = presetCounts(preset, 8);
    const { settings } = roomConfiguration({ settings: {
      preset, roleCounts: counts, speechSeconds: 90, midDiscussionConfrontation: true,
    } });
    assert.deepEqual(settings.roleCounts, counts);
    assert.equal(settings.speechSeconds, speech);
    assert.equal(settings.discussionSeconds, discussion);
    assert.equal(settings.midDiscussionConfrontation, undefined);
    assert.equal(settings.revealNightVictimRole, preset === 'fast');
    assert.equal(settings.pressureCurveEnabled, preset !== 'fast');
    assert.equal(settings.confrontationEnabled, true);
    assert.equal(counts.doctor, preset === 'brutal' ? undefined : 1);
  }
  assert.throws(() => presetCounts('brutal', 7));
  assert.throws(() => presetCounts('classic', 16));
  assert.throws(() => roomConfiguration({ settings: {
    preset: 'fast', roleCounts: { mafia: 2, citizen: 3 },
  } }));
});
