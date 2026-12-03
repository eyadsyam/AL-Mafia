import 'dart:convert';
import 'dart:io';

import 'package:mafia_master/engine/clock.dart';
import 'package:mafia_master/engine/match_engine.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/models/player.dart';
import 'package:mafia_master/engine/presets.dart';
import 'package:mafia_master/engine/pressure.dart';
import 'package:mafia_master/engine/resolver.dart';
import 'package:mafia_master/engine/rules_choice.dart';
import 'package:test/test.dart';

void main() {
  final vectors =
      jsonDecode(
            File('supabase/tests/rules_choice_vectors.json').readAsStringSync(),
          )
          as Map<String, dynamic>;

  test('ready settings and deals agree with MatchPreset for 5–20', () {
    for (final preset in MatchPreset.values) {
      for (var count = 5; count <= 20; count++) {
        if (!preset.availableFor(count)) continue;
        final choice = RulesChoice.ready(preset, count);
        final decoded = RulesChoice.fromJson(choice.toJson());
        expect(decoded.preset.name, preset.name);
        expect(decoded.settings, preset.settings);
        expect(decoded.roleCounts, preset.roleCounts(count));
      }
    }
    expect(() => RulesChoice.ready(MatchPreset.brutal, 7), throwsArgumentError);
    final brutal = RulesChoice.ready(MatchPreset.brutal, 8);
    expect(brutal.settings.midDiscussionConfrontation, isTrue);
    expect(brutal.toJson(online: true)['midDiscussionConfrontation'], isFalse);
    expect(brutal.onlineSettings.confrontationEnabled, isTrue);
  });

  test('the existing formula makes complete 21–30 seat deals', () {
    for (final preset in MatchPreset.values) {
      for (var count = 21; count <= 30; count++) {
        final choice = RulesChoice.ready(preset, count);
        final engine = MatchEngine(clock: Clocks.monotonic());
        final match = engine.start(
          names: List.generate(count, (seat) => 'Seat $seat'),
          roleCounts: choice.roleCounts,
          settings: choice.settings,
          seed: count,
        );
        expect(match.isPlayerCountValid, isTrue);
        expect(match.players, hasLength(count));
        expect(choice.roleCounts[Role.mafia], 3);
        expect(choice.roleCounts[Role.detective], 1);
        expect(
          choice.roleCounts[Role.doctor],
          preset == MatchPreset.brutal ? null : 1,
        );
      }
    }
    expect(
      () => RulesChoice.ready(MatchPreset.classic, 31),
      throwsArgumentError,
    );
  });

  for (final vector in vectors['custom'] as List<dynamic>) {
    test('custom validation for ${vector['roleCounts']}', () {
      final json = {'preset': 'custom', ...vector as Map<String, dynamic>};
      if (vector['valid'] == true) {
        final choice = RulesChoice.fromJson(json);
        expect(choice.toJson()['roleCounts'], vector['roleCounts']);
        expect(RulesChoice.fromJson(choice.toJson()).settings, choice.settings);
      } else {
        expect(() => RulesChoice.fromJson(json), throwsFormatException);
      }
    });
  }

  test('pressure and reveal match the shared vectors', () {
    for (final vector in vectors['pressure'] as List<dynamic>) {
      final settings = MatchSettings(
        speechSeconds: vector['speech'] as int,
        discussionSeconds: vector['discussion'] as int,
        pressureCurveEnabled: vector['enabled'] as bool,
      );
      final living = vector['living'] as int;
      expect([
        PressureCurve.speechSeconds(settings, living),
        PressureCurve.discussionSeconds(settings, living),
      ], vector['expected']);
    }

    final roster = [
      for (final player in vectors['roster'] as List<dynamic>)
        Player(
          seat: player['seat'] as int,
          name: 'Seat ${player['seat']}',
          role: Role.values.byName(player['role'] as String),
          status: player['alive'] == true
              ? PlayerStatus.alive
              : PlayerStatus.dead,
        ),
    ];
    for (final vector in vectors['reveal'] as List<dynamic>) {
      final revealed = nightVictimRoles(
        enabled: vector['enabled'] as bool,
        deaths: (vector['deaths'] as List).cast<int>().toSet(),
        roster: roster,
      );
      expect(
        revealed.map((seat, role) => MapEntry('$seat', role.name)),
        vector['expected'],
      );
    }
  });
}
