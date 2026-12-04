import 'models/enums.dart';
import 'models/match_settings.dart';

/// Doc 19's replacement roles. Both preset experiments and the start gate
/// use the same minimums and team counts.
enum OptionalRoleRule {
  jester(Role.jester, Role.mafia, 7),
  godfather(Role.godfather, Role.mafia, 11),
  guard(Role.guard, Role.citizen, 6),
  undertaker(Role.undertaker, Role.citizen, 6);

  const OptionalRoleRule(this.role, this.replaces, this.minimumPlayers);
  final Role role;
  final Role replaces;
  final int minimumPlayers;

  bool enabled(MatchSettings settings) => switch (this) {
    jester => settings.jesterEnabled,
    godfather => settings.godfatherEnabled,
    guard => settings.guardEnabled,
    undertaker => settings.undertakerEnabled,
  };
}

const int newRolesCombinationMinimum = 14;

int mafiaTeamCount(Map<Role, int> counts) => counts.entries
    .where((entry) => entry.key.alignment == Alignment.mafia)
    .fold(0, (sum, entry) => sum + entry.value);

/// Applies the switches to a base deck, keeping its size and team split.
/// Returns null if the requested switches cannot be supplied by that deck.
Map<Role, int>? replaceOptionalRoles(
  Map<Role, int> base,
  MatchSettings settings,
) {
  final counts = Map<Role, int>.of(base);
  for (final rule in OptionalRoleRule.values) {
    if (!rule.enabled(settings)) continue;
    final available = counts[rule.replaces] ?? 0;
    if (available <= 0) return null;
    if (available == 1) {
      counts.remove(rule.replaces);
    } else {
      counts[rule.replaces] = available - 1;
    }
    counts[rule.role] = 1;
  }
  return counts;
}

/// Blocking failures introduced by Doc 19. The older validation rules still
/// run in their existing entry points.
Iterable<String> newRoleDeckIssues(int players, Map<Role, int> counts) sync* {
  if (players < newRolesCombinationMinimum &&
      [
        Role.guard,
        Role.undertaker,
        Role.godfather,
      ].every((r) => (counts[r] ?? 0) > 0)) {
    yield 'new_roles_combo_min_players';
  }
  final mafia = mafiaTeamCount(counts);
  if (mafia > 0 &&
      (counts[Role.mafia] ?? 0) + (counts[Role.godfather] ?? 0) < 1) {
    yield 'no_killer';
  }
  for (final rule in OptionalRoleRule.values) {
    final count = counts[rule.role] ?? 0;
    if (count <= 0) continue;
    if (count > 1) yield 'one_${rule.name}_only';
    if (players < rule.minimumPlayers) yield '${rule.name}_min_players';
    if (rule.replaces == Role.mafia && mafia < 2) {
      yield '${rule.name}_needs_two_mafia';
    }
  }
}
