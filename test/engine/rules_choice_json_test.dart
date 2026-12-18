import 'package:mafia_master/engine/models/enums.dart';
import 'package:mafia_master/engine/models/match_settings.dart';
import 'package:mafia_master/engine/presets.dart';
import 'package:mafia_master/engine/rules_choice.dart';
import 'package:test/test.dart';

/// `RulesChoice.fromJson` reads a choice that was saved on the phone or sent
/// by the room, so it must reject anything malformed or tampered with as a
/// FormatException, never let a raw TypeError or ArgumentError escape.
void main() {
  Map<String, dynamic> json(RulesChoice c) =>
      Map<String, dynamic>.of(c.toJson());

  group('round trip', () {
    for (final preset in MatchPreset.values) {
      test('${preset.name} at 8 seats', () {
        if (!preset.availableFor(8)) return;
        final choice = RulesChoice.ready(preset, 8);
        final back = RulesChoice.fromJson(json(choice));
        expect(back.preset.name, preset.name);
        expect(back.roleCounts, choice.roleCounts);
        expect(back.settings, choice.settings);
      });
    }

    test('custom keeps its own settings and counts', () {
      final ready = RulesChoice.ready(MatchPreset.classic, 8);
      final custom = RulesChoice.custom(ready.settings, ready.roleCounts);
      final back = RulesChoice.fromJson(json(custom));
      expect(back.preset, RulesPreset.custom);
      expect(back.roleCounts, custom.roleCounts);
      expect(back.settings, custom.settings);
    });
  });

  test('the online JSON always turns mid-discussion confrontation off', () {
    final ready = RulesChoice.ready(MatchPreset.classic, 8);
    final custom = RulesChoice.custom(
      ready.settings.copyWith(midDiscussionConfrontation: true),
      ready.roleCounts,
    );
    expect(custom.toJson()['midDiscussionConfrontation'], isTrue);
    expect(custom.toJson(online: true)['midDiscussionConfrontation'], isFalse);
  });

  test('roleCounts cannot be changed after construction', () {
    final choice = RulesChoice.ready(MatchPreset.classic, 8);
    expect(() => choice.roleCounts[Role.citizen] = 99, throwsUnsupportedError);
  });

  group('rejects as FormatException', () {
    final good = json(RulesChoice.ready(MatchPreset.classic, 8));

    void rejects(String why, Map<String, dynamic> bad) {
      test(why, () {
        expect(() => RulesChoice.fromJson(bad), throwsFormatException);
      });
    }

    rejects('an unknown preset', {...good, 'preset': 'chaos'});
    rejects('a missing preset', {...good}..remove('preset'));
    rejects('missing roleCounts', {...good}..remove('roleCounts'));
    rejects('an unknown role', {
      ...good,
      'roleCounts': {
        ...(good['roleCounts'] as Map).cast<String, dynamic>(),
        'wizard': 1,
      },
    });
    rejects('a non-integer count', {
      ...good,
      'roleCounts': {
        ...(good['roleCounts'] as Map).cast<String, dynamic>(),
        'citizen': '3',
      },
    });
    rejects('a ready preset whose counts were edited', () {
      final counts = Map<String, dynamic>.of(
        (good['roleCounts'] as Map).cast<String, dynamic>(),
      );
      // Same seat total, different deal: one citizen becomes a mafioso.
      counts['citizen'] = (counts['citizen'] as int) - 1;
      counts['mafia'] = (counts['mafia'] as int) + 1;
      return {...good, 'roleCounts': counts};
    }());
    rejects('a ready preset at a seat count it does not support', {
      ...good,
      'roleCounts': {'mafia': 1, 'citizen': 1},
    });
    rejects('a custom choice whose sniper count contradicts its settings', {
      ...good,
      'preset': 'custom',
      'sniperEnabled': false,
      'roleCounts': {
        ...(good['roleCounts'] as Map).cast<String, dynamic>(),
        'sniper': 1,
      },
    });
  });

  test('MatchSettings defaults fill keys a custom choice leaves out', () {
    final ready = RulesChoice.ready(MatchPreset.classic, 8);
    final minimal = <String, dynamic>{
      'preset': 'custom',
      'roleCounts': json(ready)['roleCounts'],
    };
    final back = RulesChoice.fromJson(minimal);
    expect(back.preset, RulesPreset.custom);
    expect(
      back.settings.sniperEnabled,
      const MatchSettings.defaults().sniperEnabled,
    );
  });
}
