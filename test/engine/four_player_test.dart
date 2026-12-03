import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mafia_master/engine/clock.dart';
import 'package:mafia_master/engine/four_player_deck.dart';
import 'package:mafia_master/engine/match_engine.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/presets.dart';
import 'package:mafia_master/engine/win_check.dart';
import 'package:mafia_master/transport/room_codec.dart';

import '../support/balance_driver.dart';

void main() {
  final vectors =
      jsonDecode(
            File('supabase/tests/four_player_vectors.json').readAsStringSync(),
          )
          as Map<String, dynamic>;
  const names = ['A', 'B', 'C', 'D'];
  const settings = MatchSettings(fourPlayerOnline: true);
  final engine = MatchEngine(clock: Clocks.monotonic());

  test(
    'the online room codec carries the server rule and defaults to five',
    () {
      expect(
        settingsFromJson({'fourPlayerOnline': true}).fourPlayerOnline,
        isTrue,
      );
      expect(settingsFromJson(const {}).fourPlayerOnline, isFalse);
    },
  );

  test('only the fixed online four-deck can start at four', () {
    expect(
      () => engine.start(
        names: names,
        roleCounts: fourPlayerDeck,
        settings: const MatchSettings(),
        seed: 1,
      ),
      throwsArgumentError,
    );
    expect(
      () => engine.start(
        names: names,
        roleCounts: {
          Role.mafia: 1,
          Role.doctor: 1,
          Role.sniper: 1,
          Role.citizen: 1,
        },
        settings: settings,
        seed: 1,
      ),
      throwsArgumentError,
    );
    expect(
      () => engine.start(
        names: names,
        roleCounts: fourPlayerDeck,
        settings: settings.copyWith(elderEnabled: true),
        seed: 1,
      ),
      throwsArgumentError,
    );
    expect(MatchSettings.fromJson(settings.toJson()), settings);
  });

  test('seeded deal and every four-player ending match the server fixture', () {
    final match = engine.start(
      names: names,
      roleCounts: fourPlayerDeck,
      settings: settings,
      seed: vectors['seed'] as int,
    );
    expect(match.isPlayerCountValid, isTrue);
    expect(match.players.map((p) => p.role.name), vectors['deal']);
    final endings = vectors['winByLivingSeatMask'] as List<dynamic>;
    for (final (mask, winner) in endings.indexed) {
      final players = [
        for (final p in match.players)
          p.copyWith(
            status: mask & (1 << p.seat) != 0
                ? PlayerStatus.alive
                : PlayerStatus.dead,
          ),
      ];
      expect(
        WinChecker.outcomeFor(players)?.name,
        winner,
        reason: 'mask $mask',
      );
    }
  });

  test(
    'four-player balance over 5,000 seeded matches',
    () {
      const matches = 5000;
      var mafiaWins = 0;
      for (var seed = 0; seed < matches; seed++) {
        final result = simulateMatch(
          preset: MatchPreset.classic,
          players: 4,
          seed: seed,
          town: TownPolicy.naive,
          settings: MatchPreset.classic.settings.copyWith(
            fourPlayerOnline: true,
          ),
          roleCounts: fourPlayerDeck,
        );
        if (result.mafiaWon) mafiaWins++;
      }
      // Report the agreed range separately so an out-of-band result does not
      // hide evidence that all simulated matches completed.
      // ignore: avoid_print
      print(
        'Four-player balance: $mafiaWins/$matches Mafia wins '
        '(${(100 * mafiaWins / matches).toStringAsFixed(2)}%)',
      );
      expect(mafiaWins, inInclusiveRange(1, matches - 1));
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
