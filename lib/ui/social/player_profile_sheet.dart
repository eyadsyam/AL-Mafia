import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/asset_constants.dart';
import '../economy/cosmetic_paint.dart';
import '../l10n_ext.dart';
import '../theme/design_tokens.dart';
import '../theme/mafia_theme.dart';
import '../western_digits.dart';
import '../widgets/deck/deck_buttons.dart';
import '../widgets/deck/deck_public.dart' show showDeckSheet;
import '../widgets/feathered_art.dart';
import 'directory.dart';
import 'friends.dart' show FriendsController, HandleRequest, friendsProvider;

/// People search: anybody's public profile, by @handle
/// (20261119002500_people_search.sql). Every number is from finished online
/// matches only, so nothing tells a role of a match being played (doc 05).
final playerProfileProvider = FutureProvider.autoDispose
    .family<PublicProfile?, String>(
      (ref, handle) => ref.read(directoryApiProvider).profile(handle),
    );

Future<void> showPlayerProfileSheet(
  BuildContext context, {
  required String handle,
  required String name,
  String? inviteRoomId,
}) => showDeckSheet<void>(
  context: context,
  title: name,
  body: (_) => PlayerProfileBody(handle: handle, inviteRoomId: inviteRoomId),
);

class PlayerProfileBody extends ConsumerStatefulWidget {
  final String handle;

  /// From a lobby: «اعزمه» brings him to this room.
  final String? inviteRoomId;
  const PlayerProfileBody({super.key, required this.handle, this.inviteRoomId});

  static const addKey = ValueKey('player_profile_add');
  static const inviteKey = ValueKey('player_profile_invite');

  @override
  ConsumerState<PlayerProfileBody> createState() => _PlayerProfileBodyState();
}

class _PlayerProfileBodyState extends ConsumerState<PlayerProfileBody> {
  bool _busy = false;
  String? _note;
  bool _invited = false;

  Future<void> _ask() async {
    if (_busy) return;
    final l = context.l10n;
    setState(() => _busy = true);
    final FriendsController friends = ref.read(friendsProvider.notifier);
    final result = await friends.requestByHandle(widget.handle);
    if (!mounted) return;
    ref.invalidate(playerProfileProvider(widget.handle));
    setState(() {
      _busy = false;
      _note = switch (result) {
        HandleRequest.sent => null,
        HandleRequest.refused => l.friendHandleRefused,
        HandleRequest.limited => l.friendLimitReached,
        HandleRequest.failed => l.inviteFailed,
      };
    });
  }

  Future<void> _invite() async {
    final room = widget.inviteRoomId;
    if (room == null || _busy) return;
    setState(() => _busy = true);
    final sent = await ref
        .read(directoryApiProvider)
        .inviteHandle(widget.handle, room);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _invited = sent;
      _note = sent ? null : context.l10n.inviteFailed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = context.spacing;
    final c = context.colors;
    final type = context.typography;
    final profile = ref.watch(playerProfileProvider(widget.handle));

    Widget stat(int value, String label) => Expanded(
      child: Column(
        children: [
          Text(westernDigits('$value'), style: DeckTokens.title(type)),
          Text(
            label,
            style: type.caption.copyWith(color: c.textMuted),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );

    return profile.when(
      loading: () => Padding(
        padding: EdgeInsets.all(s.xl),
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => _Unavailable(text: l.inviteFailed),
      data: (p) {
        if (p == null) return _Unavailable(text: l.profileUnavailable);
        final (Color? dot, String where) = switch (p.presence) {
          DirectoryPresence.lobby => (c.accentGold, l.peopleInLobby),
          DirectoryPresence.playing => (c.accentCrimson, l.friendsPlaying),
          DirectoryPresence.online => (c.accentSage, l.peopleOnline),
          DirectoryPresence.away => (null, l.friendsAway),
        };
        final action = switch (p.rel) {
          DirectoryRel.friend => _Status(text: l.peopleFriend, lit: true),
          DirectoryRel.sent => _Status(text: l.profileRequestSent),
          DirectoryRel.received => BoneButton(
            key: PlayerProfileBody.addKey,
            label: l.profileAcceptRequest,
            onPressed: _busy ? null : _ask,
          ),
          DirectoryRel.none when p.canAdd => BoneButton(
            key: PlayerProfileBody.addKey,
            label: l.profileAddFriend,
            onPressed: _busy ? null : _ask,
          ),
          DirectoryRel.none => _Status(text: l.profileClosed),
        };
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: PresenceAvatar(
                gender: p.gender,
                frame: p.frame,
                dot: dot,
                lit: dot != null,
                size: PeopleTokens.profileAvatar,
              ),
            ),
            SizedBox(height: s.sm),
            CosmeticNameplate(
              name: p.name,
              plate: p.plate,
              textAlign: TextAlign.center,
              style: type.title.copyWith(color: c.textPrimary),
            ),
            Text(
              '@${p.handle}',
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              style: type.body.copyWith(color: c.textSecondary),
            ),
            SizedBox(height: s.xs),
            Text(
              westernDigits('${l.councilLevel(p.level)}${l.listSeparator}$where'),
              textAlign: TextAlign.center,
              style: type.caption.copyWith(
                color: dot ?? c.textMuted,
              ),
            ),
            SizedBox(height: s.lg),
            Row(
              children: [
                stat(p.matches, l.profileMatches),
                stat(p.wins, l.profileWins),
                stat(p.matchesTogether, l.friendStatTogether),
              ],
            ),
            SizedBox(height: s.xs),
            Text(
              l.friendStatsNote,
              textAlign: TextAlign.center,
              style: type.caption.copyWith(color: c.textMuted),
            ),
            SizedBox(height: s.lg),
            action,
            if (widget.inviteRoomId != null) ...[
              SizedBox(height: s.sm),
              _invited
                  ? _Status(text: l.friendsInvited, lit: true)
                  : RimButton(
                      key: PlayerProfileBody.inviteKey,
                      label: l.friendsInvite,
                      onPressed: _busy ? null : _invite,
                    ),
            ],
            if (_note != null) ...[
              SizedBox(height: s.sm),
              Text(
                _note!,
                textAlign: TextAlign.center,
                style: type.caption.copyWith(color: c.textMuted),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _Status extends StatelessWidget {
  final String text;
  final bool lit;
  const _Status({required this.text, this.lit = false});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: context.typography.body.copyWith(
          color: lit ? c.accentGold : c.textMuted,
        ),
      ),
    );
  }
}

class _Unavailable extends StatelessWidget {
  final String text;
  const _Unavailable({required this.text});

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.lg),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: context.typography.body.copyWith(color: context.colors.textMuted),
    ),
  );
}

/// A player's picture: the equipped frame, the feathered portrait, and a dot
/// in the corner saying where he is (none when away).
class PresenceAvatar extends StatelessWidget {
  final String gender;
  final String? frame;
  final Color? dot;
  final bool lit;
  final double size;
  const PresenceAvatar({
    super.key,
    required this.gender,
    this.frame,
    this.dot,
    this.lit = false,
    this.size = FriendsTokens.avatar,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final dotSize = size * PeopleTokens.dotShare;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CosmeticFrameRing(
            frame: frame,
            diameter: size,
            child: SizedBox.square(
              dimension: size,
              child: FeatheredArt(
                feather: Feather.portrait,
                halo: lit,
                child: Image.asset(
                  gender == 'female'
                      ? AppCouncilArt.avatarFemale
                      : AppCouncilArt.avatarMale,
                  fit: BoxFit.contain,
                  color: lit ? colors.accentGold : colors.textSecondary,
                  excludeFromSemantics: true,
                ),
              ),
            ),
          ),
          if (dot != null)
            PositionedDirectional(
              bottom: 0,
              end: 0,
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  color: dot,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.surfaceRaised,
                    width: PeopleTokens.dotRing,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
