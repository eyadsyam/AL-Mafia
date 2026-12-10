import 'package:mafia_master/engine/seed.dart';
import 'package:test/test.dart';

/// Pins the two seed primitives to fixed outputs.
///
/// The expected numbers were produced by the TypeScript half,
/// `supabase/functions/_shared/seed.ts`, so a change to either side that
/// breaks byte-identical output (doc 10 §5.1) fails here before it reaches
/// the trace and confrontation golden vectors, where the cause is harder to
/// find.
void main() {
  group('deriveSeed', () {
    const vectors = <(int, String, int, int)>[
      (0, 'role-shuffle', 0, 3499042907),
      (1, 'night-tiebreak', 1, 408973671),
      (42, 'doctor-tiebreak', 3, 3341970101),
      (2147483647, 'trace', 2, 3649932767),
      (4294967295, 'confrontation', 5, 3339822247),
      (123456789, 'timer-default', 304, 3450396815),
      (987654321, 'night-tiebreak', 12, 581742050),
    ];

    for (final (seed, salt, index, expected) in vectors) {
      test('($seed, $salt, $index) matches the TypeScript output', () {
        expect(deriveSeed(seed, salt, index), expected);
      });
    }

    test('always returns an unsigned 32-bit value', () {
      for (final (seed, salt, index, _) in vectors) {
        final value = deriveSeed(seed, salt, index);
        expect(value, inInclusiveRange(0, 0xFFFFFFFF));
      }
    });

    test('different salts on the same occasion give different streams', () {
      final seen = {
        for (final salt in const [
          SeedSalt.roleShuffle,
          SeedSalt.nightTieBreak,
          SeedSalt.doctorTieBreak,
          SeedSalt.trace,
          SeedSalt.confrontation,
          SeedSalt.timerDefault,
          SeedSalt.hint,
        ])
          deriveSeed(7, salt, 3),
      };
      expect(seen, hasLength(7));
    });
  });

  group('tieBreakIndex', () {
    const vectors = <(int, int, int)>[
      (0, 2, 0),
      (1, 3, 0),
      (42, 7, 2),
      (123456789, 5, 1),
      (2147483648, 4, 1),
      (4294967295, 9, 5),
    ];

    for (final (seed, count, expected) in vectors) {
      test('($seed, $count) matches the TypeScript output', () {
        expect(tieBreakIndex(seed, count), expected);
      });
    }

    test('a single candidate or none always picks index 0', () {
      expect(tieBreakIndex(123, 1), 0);
      expect(tieBreakIndex(123, 0), 0);
    });

    test('stays inside the candidate range', () {
      for (var seed = 0; seed < 200; seed++) {
        expect(tieBreakIndex(seed * 7919, 4), inInclusiveRange(0, 3));
      }
    });
  });

  test('salt names match the server copy', () {
    // seed.ts carries the same strings; a typo on either side silently
    // produces a different but still deterministic stream.
    expect(SeedSalt.roleShuffle, 'role-shuffle');
    expect(SeedSalt.nightTieBreak, 'night-tiebreak');
    expect(SeedSalt.doctorTieBreak, 'doctor-tiebreak');
    expect(SeedSalt.trace, 'trace');
    expect(SeedSalt.confrontation, 'confrontation');
    expect(SeedSalt.timerDefault, 'timer-default');
  });
}
