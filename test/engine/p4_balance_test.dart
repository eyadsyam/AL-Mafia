import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/optional_roles.dart';
import 'package:mafia_master/engine/presets.dart';
import 'package:test/test.dart';

import '../support/balance_driver.dart';
import '../support/role_balance.dart' as grid;

void main() {
  test(
    'the eligible grid pairs each role deck with its baseline alignment',
    () {
      final decks = grid.eligibleDecks();
      expect(decks, hasLength(430));
      expect(
        decks.keys.where((cell) => cell.scenario == grid.baseline),
        hasLength(75),
      );
      for (final entry in decks.entries) {
        final baseline = decks[grid.baselineFor(entry.key)]!;
        final treatment = entry.value;
        final controlAlignment = [
          for (final row in baseline.roles.entries)
            ...List.filled(row.value, row.key.alignment),
        ];
        final pairedAlignment = [
          for (final row in treatment.roles.entries)
            ...List.filled(row.value, row.key.alignment),
        ];
        expect(pairedAlignment, controlAlignment, reason: entry.key.toString());
      }
    },
  );

  test(
    'delta markers are strict and the minimum must last through size 30',
    () {
      const baseline = (naiveWins: 500, traceWins: 500, perPolicy: 1000);
      const atFive = (naiveWins: 550, traceWins: 550, perPolicy: 1000);
      const aboveFive = (naiveWins: 551, traceWins: 550, perPolicy: 1000);
      const belowEight = (naiveWins: 419, traceWins: 420, perPolicy: 1000);
      expect(grid.exceedsDelta(atFive, baseline, 5), isFalse);
      expect(grid.exceedsDelta(aboveFive, baseline, 5), isTrue);
      expect(grid.exceedsDelta(belowEight, baseline, 8), isTrue);

      expect(
        grid.proposedMinimum([
          (players: 27, inBand: true),
          (players: 28, inBand: false),
          (players: 29, inBand: true),
          (players: 30, inBand: true),
        ]),
        29,
      );
      expect(
        grid.proposedMinimum([
          (players: 29, inBand: true),
          (players: 30, inBand: false),
        ]),
        isNull,
      );
    },
  );

  for (final town in [TownPolicy.naive, TownPolicy.trace]) {
    test('${town.name} finishes deterministic matches with each role', () {
      const flags = [
        MatchSettings(jesterEnabled: true),
        MatchSettings(godfatherEnabled: true),
        MatchSettings(guardEnabled: true),
        MatchSettings(undertakerEnabled: true),
        MatchSettings(
          jesterEnabled: true,
          godfatherEnabled: true,
          guardEnabled: true,
          undertakerEnabled: true,
        ),
      ];
      for (final enabled in flags) {
        for (final seed in [0, 11, 29]) {
          const preset = MatchPreset.classic;
          final roles = replaceOptionalRoles(preset.roleCounts(10), enabled)!;
          final settings = preset.settings.copyWith(
            jesterEnabled: enabled.jesterEnabled,
            godfatherEnabled: enabled.godfatherEnabled,
            guardEnabled: enabled.guardEnabled,
            undertakerEnabled: enabled.undertakerEnabled,
          );
          BalanceResult play() => simulateMatch(
            preset: preset,
            players: 10,
            seed: seed,
            town: town,
            settings: settings,
            roleCounts: roles,
          );
          final first = play();
          final repeat = play();
          expect(first.moves, greaterThan(10));
          expect(repeat.moves, first.moves);
          expect(repeat.outcome, first.outcome);
        }
      }
    });
  }
}
