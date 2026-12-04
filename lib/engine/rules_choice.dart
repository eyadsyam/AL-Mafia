import 'balance_guard.dart';
import 'models/enums.dart';
import 'models/match_settings.dart';
import 'optional_roles.dart';
import 'presets.dart';

enum RulesPreset { fast, classic, brutal, custom }

/// A complete choice for a table. The JSON keys match room settings.
class RulesChoice {
  final RulesPreset preset;
  final MatchSettings settings;
  final Map<Role, int> roleCounts;

  RulesChoice._(this.preset, this.settings, Map<Role, int> counts)
    : roleCounts = Map.unmodifiable(counts);

  factory RulesChoice.ready(MatchPreset preset, int playerCount) {
    if (!preset.availableFor(playerCount) || playerCount > 30) {
      throw ArgumentError.value(
        playerCount,
        'playerCount',
        'Preset unavailable',
      );
    }
    return RulesChoice._(
      RulesPreset.values.byName(preset.name),
      preset.settings,
      preset.roleCounts(playerCount),
    );
  }

  factory RulesChoice.custom(MatchSettings settings, Map<Role, int> counts) {
    final count = counts.values.fold(0, (total, count) => total + count);
    final report = BalanceGuard.evaluate(
      playerCount: count,
      roleCounts: counts,
    );
    final issues = [
      for (final issue in report.issues)
        if (issue.blocking) issue.code,
      if ((counts[Role.silencer] ?? 0) != (settings.silencerEnabled ? 1 : 0))
        'silencer_setting_mismatch',
      if ((counts[Role.elder] ?? 0) != (settings.elderEnabled ? 1 : 0))
        'elder_setting_mismatch',
      if ((counts[Role.sniper] ?? 0) != (settings.sniperEnabled ? 1 : 0))
        'sniper_setting_mismatch',
      for (final rule in OptionalRoleRule.values)
        if ((counts[rule.role] ?? 0) != (rule.enabled(settings) ? 1 : 0))
          '${rule.name}_setting_mismatch',
    ];
    if (issues.isNotEmpty) throw ArgumentError(issues.join(', '));
    return RulesChoice._(RulesPreset.custom, settings, counts);
  }

  // P2a decision (2026-12-03): online confrontations open the day.
  // The saved offline choice still carries its mid-discussion setting.
  MatchSettings get onlineSettings =>
      settings.copyWith(midDiscussionConfrontation: false);

  Map<String, dynamic> toJson({bool online = false}) => {
    'preset': preset.name,
    ...(online ? onlineSettings : settings).toJson(),
    'roleCounts': {
      for (final entry in roleCounts.entries) entry.key.name: entry.value,
    },
  };

  factory RulesChoice.fromJson(Map<String, dynamic> json) {
    try {
      final preset = RulesPreset.values.byName(json['preset'] as String);
      final counts = {
        for (final entry
            in (json['roleCounts'] as Map<String, dynamic>).entries)
          Role.values.byName(entry.key): entry.value as int,
      };
      if (preset == RulesPreset.custom) {
        return RulesChoice.custom(
          MatchSettings.fromJson({
            ...const MatchSettings.defaults().toJson(),
            ...json,
          }),
          counts,
        );
      }
      final ready = RulesChoice.ready(
        MatchPreset.values.byName(preset.name),
        counts.values.fold(0, (total, count) => total + count),
      );
      if (Role.values.any(
        (role) => (counts[role] ?? 0) != (ready.roleCounts[role] ?? 0),
      )) {
        throw const FormatException('Role counts do not match the preset');
      }
      return ready;
    } on ArgumentError catch (error) {
      throw FormatException('Invalid rules choice', error.message);
    } on TypeError {
      throw const FormatException('Invalid rules choice');
    }
  }
}
