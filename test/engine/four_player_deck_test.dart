import 'package:mafia_master/engine/four_player_deck.dart';
import 'package:mafia_master/engine/models/enums.dart';
import 'package:test/test.dart';

/// The four-player deal is computed twice: by `dealFourPlayerDeck` here and by
/// `shuffle` in `supabase/functions/start_match/index.ts`. Both claim the same
/// xorshift32 and the same card order, and a disagreement would hand a player
/// one role on the server and another on their phone.
///
/// The expected hands below were produced by the TypeScript `shuffle` over the
/// deck `[mafia, doctor, citizen, citizen]`.
void main() {
  const m = Role.mafia, d = Role.doctor, c = Role.citizen;

  group('dealFourPlayerDeck matches the server', () {
    const vectors = <int, List<Role>>{
      0: [d, c, c, m],
      1: [m, c, c, d],
      7: [m, c, d, c],
      42: [c, c, d, m],
      2147483647: [m, c, d, c],
      2147483648: [c, c, d, m],
      4294967295: [m, d, c, c],
      123456789: [c, c, m, d],
    };

    vectors.forEach((seed, expected) {
      test('seed $seed', () {
        expect(dealFourPlayerDeck(seed), expected);
      });
    });
  });

  test('every deal is the fixed deck, reordered', () {
    for (var seed = 0; seed < 500; seed++) {
      final hand = dealFourPlayerDeck(seed * 2654435761);
      expect(hand, hasLength(4));
      expect(hand.where((r) => r == Role.mafia), hasLength(1));
      expect(hand.where((r) => r == Role.doctor), hasLength(1));
      expect(hand.where((r) => r == Role.citizen), hasLength(2));
    }
  });

  test('the same seed always gives the same hand', () {
    expect(dealFourPlayerDeck(99), dealFourPlayerDeck(99));
  });

  test('only the low 32 bits of the seed matter, as on the server', () {
    expect(dealFourPlayerDeck(0x100000007), dealFourPlayerDeck(7));
  });

  test('the Mafia seat is not stuck in one place across seeds', () {
    final seats = {
      for (var seed = 1; seed < 200; seed++)
        dealFourPlayerDeck(seed).indexOf(Role.mafia),
    };
    expect(seats, {0, 1, 2, 3});
  });

  group('isFourPlayerDeck', () {
    test('accepts exactly one Mafia, one Doctor and two Citizens', () {
      expect(isFourPlayerDeck(fourPlayerDeck), isTrue);
      expect(
        isFourPlayerDeck({Role.citizen: 2, Role.doctor: 1, Role.mafia: 1}),
        isTrue,
      );
    });

    test('rejects any other mix', () {
      expect(isFourPlayerDeck({Role.mafia: 1, Role.citizen: 3}), isFalse);
      expect(
        isFourPlayerDeck({Role.mafia: 2, Role.doctor: 1, Role.citizen: 1}),
        isFalse,
      );
      expect(
        isFourPlayerDeck({
          Role.mafia: 1,
          Role.doctor: 1,
          Role.citizen: 2,
          Role.detective: 1,
        }),
        isFalse,
      );
    });

    test('treats an explicit zero like an absent role', () {
      expect(isFourPlayerDeck({...fourPlayerDeck, Role.detective: 0}), isTrue);
    });
  });
}
