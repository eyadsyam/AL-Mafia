import '../../widgets/mafia_kit.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import '../../../app/text_formatters.dart' show RoomCodeFormatter;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../social/push_prompt.dart';
import '../../economy/economy_capabilities.dart';
import '../../economy/room_referral.dart';
import '../../economy/interstitial_coordinator.dart';
import '../../../data/player_profile.dart';
import '../../economy/wallet.dart';
import '../../../data/online_session_store.dart';
import '../../../engine/models/enums.dart';
import '../../../engine/models/player.dart';
import '../../../platform/voice/web_playout.dart';
import '../../../platform/audio_director.dart';
import '../../../engine/views.dart';
import '../../../transport/game_snapshot.dart';
import '../../../transport/room_codec.dart';
import '../../l10n_ext.dart';
import '../../theme/design_tokens.dart';
import '../../theme/mafia_theme.dart';
import '../../widgets/storage_warning_note.dart';
import '../../widgets/back_action.dart';
import '../../widgets/connection_problem.dart';
import '../../widgets/skeleton_rows.dart';
import '../../western_digits.dart';
import '../../friendly_error.dart';
import '../../widgets/player_avatar.dart';
import '../../widgets/experience_surface.dart';
import '../setup/profile_screen.dart';
import '../setup/setup_draft.dart' show setupDraftProvider;
import '../../../platform/metrics.dart' show metricsClientProvider;
import 'match_queue.dart';
import 'nobody_waiting_card.dart';
import 'queue_sheet.dart';
import 'online_session.dart';
import 'room_settings_panel.dart';
import 'terms_sync.dart';
import 'safety_center.dart';
import '../../economy/waiting_banner.dart';
import '../../economy/native_ad_card.dart';
import '../../social/friends.dart';
import '../../missions/casebook_sheet.dart';
import '../../missions/thursday.dart';

/// Public rooms are the front door; identity belongs to the saved profile.
///
/// The player always chooses the room. Nothing on this screen seats anybody
/// automatically: the list only reads, and a room is entered by tapping it,
/// by code, or by creating one.
class OnlineEntryScreen extends ConsumerStatefulWidget {
  final VoidCallback onJoined;

  /// The screen's logical parent — the online/offline choice — not a match
  /// setup. Kept apart from any "play offline" path on purpose.
  final VoidCallback onBack;
  final String? initialCode;
  final String? initialReferralCode;

  /// Home's «ارجع لأوضتك»: take the stored seat back as soon as it is known to
  /// be this player's, instead of waiting for a second tap on «كمل».
  final bool autoResume;
  const OnlineEntryScreen({
    super.key,
    required this.onJoined,
    required this.onBack,
    this.initialCode,
    this.initialReferralCode,
    this.autoResume = false,
  });
  static const codeField = ValueKey('online_code');
  static const hostButton = ValueKey('online_host');
  static const quickMatchButton = ValueKey('online_quick_match');
  static const haveCodeButton = ValueKey('online_have_code');
  static const joinButton = ValueKey('online_join');
  static const closeCodeButton = ValueKey('online_code_close');
  static const browseButton = ValueKey('online_browse');
  static const browseList = ValueKey('online_browse_list');
  static const errorText = ValueKey('online_error');
  static const leaveTableCancel = ValueKey('online_leave_table_cancel');
  static const leaveTableConfirm = ValueKey('online_leave_table_confirm');
  static const safetyNotice = ValueKey('online_safety_notice');
  static const resumeButton = ValueKey('online_resume');
  static const discardButton = ValueKey('online_discard_resume');
  static const storageWarning = ValueKey('online_storage_warning');
  static const backButton = ValueKey('online_back');
  static const staleNotice = ValueKey('online_rooms_stale');
  @override
  ConsumerState<OnlineEntryScreen> createState() => _OnlineEntryScreenState();
}

enum _Step { browse, join, create }

class _OnlineEntryScreenState extends ConsumerState<OnlineEntryScreen> {
  /// The code of a room the player tried to enter while still seated at an
  /// unfinished table (M4); the screen asks before walking them out of it.
  String? _leaveFor;

  late final _code = TextEditingController(
    text: widget.initialCode?.toUpperCase() ?? '',
  );
  late _Step _step = widget.initialCode == null ? _Step.browse : _Step.join;
  List<PublicRoom> _rooms = [];
  bool _loading = true;
  bool _quickMatchBusy = false;

  /// The last read failed. [_rooms] is still the last good list, if there was
  /// one, and the screen says it may be out of date instead of emptying it.
  bool _browseFailed = false;
  bool _everLoaded = false;
  bool _nearlyReadyOnly = false;

  /// One read at a time, and one pending timer at most.
  bool _inFlight = false;
  Timer? _poll;
  Duration _wait = MafiaTiming.publicRoomsRefresh;
  bool _foreground = true;
  late final AppLifecycleListener _lifecycle;
  bool _editing = false;
  OnlineRoomResume? _resume;
  RoomOptions _room = const RoomOptions();
  static const _defaultSettings = <String, dynamic>{
    'maxPlayers': 10,
    'voice': true,
    'muteAllAtNight': true,
    'speechSeconds': 45,
    'discussionSeconds': 300,
    'openVoting': false,
    'traceEnabled': true,
    'discussionMode': 'structured',
    'confrontationEnabled': true,
    'whisperEnabled': true,
    'scenarioCode': 'classic',
  };
  final Map<String, dynamic> _settings = {..._defaultSettings};
  @override
  void initState() {
    super.initState();
    // The open-ballot default the settings screens save (marked «أونلاين
    // بس» there) starts the room the player creates; the room's own settings
    // panel can still change it.
    _settings['openVoting'] = ref.read(setupDraftProvider).settings.openVoting;
    _lifecycle = AppLifecycleListener(onStateChange: _onLifecycle);
    _refresh();
    _loadResume();
    unawaited(_loadSafetyNotice());
    // O1: a player still in the queue (a «الأوضة كملت» push, or the app
    // reopened) sees the queue sheet again, or walks into the room the queue
    // already seated him in.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_resumeQueue());
    });
    // Invites reach a closed app only through a registered device: ask here,
    // where an invite is the next thing that can happen, not only when this
    // player first invites someone or catches one with the app open.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(ref.read(pushPromptProvider).askInContext());
    });
    // A room link's referral survives a room that filled or started before
    // this player got in: the next room they enter records it.
    final referral = widget.initialReferralCode;
    if (referral != null) unawaited(RoomReferral.remember(referral));
  }

  /// F11: a warning or restriction this account has not seen yet. Shown once,
  /// inline above the tables, until the player acknowledges it.
  Map<String, dynamic>? _safetyNotice;

  Future<void> _loadSafetyNotice() async {
    try {
      final caps = await ref.read(economyCapabilitiesProvider.future);
      if (!caps.safetyV11) return;
      final backend = await ref.read(onlineBackendFactoryProvider)();
      await backend.ensureSession();
      final status = await backend.call('player_safety', {'action': 'status'});
      final notices = [
        for (final n in (status['notices'] as List? ?? const []))
          if (n is Map && n['id'] is String) Map<String, dynamic>.from(n),
      ];
      if (mounted) {
        setState(() => _safetyNotice = notices.isEmpty ? null : notices.first);
      }
    } catch (_) {}
  }

  Future<void> _ackSafetyNotice() async {
    final id = _safetyNotice?['id'];
    setState(() => _safetyNotice = null);
    try {
      final backend = await ref.read(onlineBackendFactoryProvider)();
      await backend.call('player_safety', {'action': 'ack', 'noticeId': id});
    } catch (_) {}
    await _loadSafetyNotice();
  }

  String _safetyNoticeText(Map<String, dynamic> notice) {
    final l = context.l10n;
    final kind = notice['kind'];
    final what = switch (kind) {
      'restrict_voice' => l.safetyNoticeVoice,
      'restrict_public' => l.safetyNoticePublic,
      'suspend' => l.safetyNoticeSuspend,
      _ => l.safetyNoticeWarn,
    };
    if (kind == 'warn') return what;
    final ends = DateTime.tryParse(notice['endsAt'] as String? ?? '');
    final when = ends == null
        ? l.safetyNoticeForever
        : l.safetyNoticeUntil(
            westernDigits(
              MaterialLocalizations.of(
                context,
              ).formatMediumDate(ends.toLocal()),
            ),
          );
    return '$what $when';
  }

  void _onLifecycle(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        final wasAway = !_foreground;
        _foreground = true;
        // Back from the background: the list is at least as old as the
        // absence, so read it now instead of on the next tick.
        if (wasAway) unawaited(_refresh());
      case AppLifecycleState.hidden ||
          AppLifecycleState.paused ||
          AppLifecycleState.detached:
        _foreground = false;
        _poll?.cancel();
      case AppLifecycleState.inactive:
        break;
    }
  }

  /// Reads the list again after [_wait], if the list is still what the player
  /// is looking at. The create panel covers it, and a backgrounded app is not
  /// looking at anything.
  void _schedule() {
    _poll?.cancel();
    if (!mounted || !_foreground || _step == _Step.create) return;
    _poll = Timer(_wait, _refresh);
  }

  Future<void> _loadResume() async {
    final connect = ref.read(onlineBackendFactoryProvider);
    var resume = await OnlineSessionStore.load();
    // A seat another account on this phone left behind is not offered: taken
    // up by this player it would seat them as somebody new in that room. It
    // stays stored for its own player to come back to.
    if (resume?.userId != null) {
      try {
        if (!resume!.belongsTo((await connect()).userId)) resume = null;
      } catch (_) {
        resume = null;
      }
    }
    if (mounted) setState(() => _resume = resume);
    if (widget.autoResume && !_autoResumed && mounted && resume != null) {
      _autoResumed = true;
      if (!ref.read(onlineSessionProvider).isInRoom) {
        await _enter(code: resume.code, resume: true);
      }
    }
  }

  bool _autoResumed = false;

  @override
  void dispose() {
    _poll?.cancel();
    _lifecycle.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    if (_inFlight || !mounted) return;
    _inFlight = true;
    _poll?.cancel();
    setState(() => _loading = true);
    try {
      final rooms = await ref.read(onlineSessionProvider.notifier).browse();
      _wait = MafiaTiming.publicRoomsRefresh;
      if (mounted) {
        setState(() {
          _rooms = rooms;
          _browseFailed = false;
          _everLoaded = true;
        });
      }
    } catch (_) {
      // Keep what was shown and say it may be stale. Back off, doubling to a
      // cap, so a server that is down is not asked every tick by every phone.
      final doubled = _wait * 2;
      _wait = doubled > MafiaTiming.publicRoomsBackoffCap
          ? MafiaTiming.publicRoomsBackoffCap
          : doubled;
      if (mounted) setState(() => _browseFailed = true);
    } finally {
      _inFlight = false;
      if (mounted) {
        setState(() => _loading = false);
        _schedule();
      }
    }
  }

  Future<void> _enter({
    bool host = false,
    bool quickMatch = false,
    bool thursday = false,
    String? code,
    bool resume = false,
    bool leaveConfirmed = false,
  }) async {
    // M4 — an invite opened in the middle of a match never walks the player
    // out of that table on its own. They are asked first, in place on this
    // screen (doc 12 §2.1: nothing is pushed over the online surface), before
    // the rules, the ad or any network; «كمل اللعب» leaves everything as it was.
    var leaveCurrent = false;
    if (!host && !quickMatch && !resume) {
      final target = code ?? _code.text;
      if (ref.read(onlineSessionProvider.notifier).seatedElsewhere(target)) {
        if (!leaveConfirmed) {
          setState(() {
            _leaveFor = target;
            _step = _Step.browse;
          });
          return;
        }
        leaveCurrent = true;
      }
    }
    if (_leaveFor != null) setState(() => _leaveFor = null);
    if (!mounted || !await acceptCommunityRules(context) || !mounted) return;
    final profile = ref.read(playerProfileProvider).valueOrNull;
    if (profile == null) return;
    // Ads v3 (phase 110): the pre-match ad comes here, on the player's own
    // tap and before any room is entered — never in the lobby, never on a
    // resume (that seat may already be in a match). Preloaded-or-skip.
    if (!resume) {
      await ref.read(interstitialCoordinatorProvider).beforeOnlineMatch();
      if (!mounted) return;
    }
    // Capture the user's room-entry gesture before authentication and the
    // network round trip. Without this, Chrome/Edge may allow getUserMedia but
    // reject the later remote audio element until the player taps playback.
    unawaited(primeWebPlayout());
    final online = ref.read(onlineSessionProvider.notifier);
    if (quickMatch) {
      final queued = await online.queueJoin(
        name: profile.name,
        gender: profile.gender.name,
      );
      if (queued) {
        await _openQueue();
        return;
      }
    } else if (thursday) {
      await online.hostThursday();
    } else if (host) {
      await online.host(
        profile.name,
        gender: profile.gender.name,
        configuration: {
          'visibility': _room.visibility,
          'title': _room.title,
          'settings': _settings,
        },
      );
    } else {
      await online.join(
        code: code ?? _code.text,
        name: profile.name,
        gender: profile.gender.name,
        leaveCurrent: leaveCurrent,
      );
    }
    if (mounted && ref.read(onlineSessionProvider).isInRoom) {
      // Joining the room is load-bearing; referral attribution is not, so it
      // never holds the player at the door.
      unawaited(
        RoomReferral.redeemAfterJoin(
          ref.read(onlineBackendFactoryProvider),
          fromLink: host ? null : widget.initialReferralCode,
        ),
      );
      // The session exists now, so the queued acceptance can be recorded.
      unawaited(syncTermsToServer(ref));
      widget.onJoined();
      return;
    }
    // The room filled, started or closed between the list and the tap. The
    // error line says so and the list is read again as it is now. The player
    // is never moved into a different room they did not pick.
    if (mounted &&
        _listRefusals.contains(ref.read(onlineSessionProvider).errorCode)) {
      unawaited(_refresh());
    }
    // The pointer may have just been proven obsolete (the room is gone, or has
    // no seat for this player any more) and dropped; the button follows it.
    if (mounted) await _loadResume();
  }

  Future<void> _startQuickMatch() async {
    if (_quickMatchBusy || ref.read(onlineSessionProvider).busy) return;
    ref.read(metricsClientProvider).record('online_action', prop: 'quick');
    setState(() => _quickMatchBusy = true);
    try {
      await _enter(quickMatch: true);
    } finally {
      if (mounted) setState(() => _quickMatchBusy = false);
    }
  }

  /// O1: the queue sheet, and the room it ends in.
  Future<void> _openQueue() async {
    if (!mounted) return;
    // The queue's whole point is the push: ask for it, in context.
    unawaited(ref.read(pushPromptProvider).askInContext());
    final room = await showQueueSheet(context);
    if (room == null || !mounted) return;
    await ref
        .read(onlineSessionProvider.notifier)
        .enterQueuedRoom(roomId: room.roomId, code: room.code, seat: room.seat);
    if (mounted && ref.read(onlineSessionProvider).isInRoom) {
      unawaited(syncTermsToServer(ref));
      widget.onJoined();
    }
  }

  Future<void> _resumeQueue() async {
    final session = ref.read(onlineSessionProvider);
    if (session.isInRoom || session.busy) return;
    final QueueStatus status;
    try {
      status = await ref.read(matchQueueApiProvider).status();
    } catch (_) {
      return;
    }
    if (!mounted || ref.read(onlineSessionProvider).busy) return;
    final room = status.room;
    if (room != null) {
      // Seated by the queue after his «أنا جاهز» (the app was closed or the
      // sheet dismissed since): that table is where he said he would be. The
      // phone never stored it, so the resume banner cannot offer it.
      await ref
          .read(onlineSessionProvider.notifier)
          .enterQueuedRoom(
            roomId: room.roomId,
            code: room.code,
            seat: room.seat,
          );
      if (mounted && ref.read(onlineSessionProvider).isInRoom) {
        widget.onJoined();
      }
      return;
    }
    if (status.queued) await _openQueue();
  }

  static const _listRefusals = {
    'ROOM_FULL',
    'ROOM_UNAVAILABLE',
    'PHASE_CLOSED',
    'ROOM_FINISHED',
    'ROOM_NOT_FOUND',
    'NOT_A_MEMBER',
  };

  /// A host's equipped packs are the default for rooms they create. Only
  /// owned codes can be equipped, and the server checks again on create.
  void _applyEquippedPacks() {
    final equipped = ref.read(walletProvider).valueOrNull?.equipped;
    if (equipped == null) return;
    for (final (slot, key) in [
      ('room_pack', 'presentationPack'),
      ('narrator', 'narratorPack'),
    ]) {
      final code = equipped[slot];
      if (code != null && !_settings.containsKey(key)) _settings[key] = code;
    }
    _room = _room.copyWith(
      presentationPack: _settings['presentationPack'] as String?,
      narratorPack: _settings['narratorPack'] as String?,
    );
  }

  Future<void> _discard() async {
    final resume = _resume;
    if (resume == null) return;
    await ref.read(onlineSessionProvider.notifier).discardResume(resume);
    if (mounted) await _loadResume();
  }

  /// The form opens before the wallet has answered; its equipped packs apply
  /// when it does. A choice the host already made there stays (see above).
  void _walletAnswered() {
    if (_step == _Step.create) setState(_applyEquippedPacks);
  }

  void _go(_Step step) {
    if (_step != step) ref.read(audioDirectorProvider).playCardTurn();
    ref.read(onlineSessionProvider.notifier).clearError();
    final fromCreate = _step == _Step.create;
    if (step == _Step.create) _applyEquippedPacks();
    setState(() => _step = step);
    if (step == _Step.create) {
      _poll?.cancel();
    } else if (fromCreate) {
      unawaited(_refresh());
    }
  }

  String? _error(OnlineSessionState state) => switch (state.errorCode) {
    null => null,
    'ROOM_NOT_FOUND' => context.l10n.onlineRoomNotFound,
    'ROOM_FULL' => context.l10n.onlineRoomFull,
    'NEW_ROOMS_PAUSED' => context.l10n.onlineNewRoomsPaused,
    'ROOM_FINISHED' => context.l10n.onlineRoomFinished,
    'PHASE_CLOSED' => context.l10n.onlineRoomStarted,
    'NOT_A_MEMBER' => context.l10n.onlineKickedByHost,
    'ALREADY_SEATED' => context.l10n.onlineAlreadySeated,
    'ROOM_UNAVAILABLE' => context.l10n.onlineRoomUnavailable,
    'NAME_NOT_ALLOWED' => context.l10n.onlineNameNotAllowed,
    'ACCOUNT_RESTRICTED' => context.l10n.onlineAccountRestricted,
    'UNREACHABLE' =>
      state.projectPaused
          ? context.l10n.onlineProjectPaused
          : context.l10n.onlineUnreachable,
    _ => friendlyCode(context.l10n, state.errorCode!),
  };

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(playerProfileProvider).valueOrNull;
    if (profile == null || _editing) {
      return ProfileScreen(
        onSaved: () => setState(() => _editing = false),
        onBack: profile == null
            ? widget.onBack
            : () => setState(() => _editing = false),
      );
    }
    final s = context.spacing;
    final c = context.colors;
    final l = context.l10n;
    ref.listen(walletProvider, (_, next) {
      if (next.valueOrNull != null) _walletAnswered();
    });
    final state = ref.watch(onlineSessionProvider);
    final visibleRooms = _nearlyReadyOnly
        ? _rooms
              .where(
                (room) =>
                    !room.isFull &&
                    !room.waiting &&
                    room.missingToStart > 0 &&
                    room.missingToStart <= 2,
              )
              .toList()
        : _rooms;
    final error = _error(state);
    final safetyNotice = _safetyNotice;
    final notice = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (safetyNotice != null)
          Padding(
            key: OnlineEntryScreen.safetyNotice,
            padding: EdgeInsets.symmetric(vertical: s.md),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _safetyNoticeText(safetyNotice),
                    style: context.typography.body.copyWith(
                      color: c.accentCrimson,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _ackSafetyNotice,
                  child: Text(l.safetyNoticeOk),
                ),
              ],
            ),
          ),
        if (error != null && _step != _Step.join)
          Padding(
            padding: EdgeInsets.symmetric(vertical: s.md),
            child: Text(
              error,
              key: OnlineEntryScreen.errorText,
              style: context.typography.body.copyWith(color: c.accentCrimson),
            ),
          ),
        if (_leaveFor != null)
          Padding(
            padding: EdgeInsets.symmetric(vertical: s.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l.onlineLeaveTableTitle,
                  style: context.typography.title.copyWith(
                    color: c.textPrimary,
                  ),
                ),
                SizedBox(height: s.xs),
                Text(
                  l.onlineLeaveTableBody,
                  style: context.typography.body.copyWith(
                    color: c.textSecondary,
                  ),
                ),
                SizedBox(height: s.sm),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        key: OnlineEntryScreen.leaveTableCancel,
                        onPressed: () => setState(() => _leaveFor = null),
                        child: Text(l.keepPlaying),
                      ),
                    ),
                    SizedBox(width: s.sm),
                    Expanded(
                      child: TextButton(
                        key: OnlineEntryScreen.leaveTableConfirm,
                        onPressed: () =>
                            _enter(code: _leaveFor, leaveConfirmed: true),
                        child: Text(
                          l.onlineLeaveTableConfirm,
                          style: context.typography.body.copyWith(
                            color: c.accentCrimson,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        if (state.storageWarning)
          StorageWarningNote(
            key: OnlineEntryScreen.storageWarning,
            onDismiss: () => ref
                .read(onlineSessionProvider.notifier)
                .dismissStorageWarning(),
          ),
      ],
    );
    return MafiaScaffold(
      body: ExperienceSurface(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints.expand(),
              child: Stack(
                children: [
                  // One reading column on a wide screen (E-4): the title
                  // used to sit at the far right and the refresh icon at the
                  // far left of a 1280px desktop window, with the offline
                  // button floating between them. The same column every other
                  // screen reads in; a phone is narrower than it and unchanged.
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: s.maxContentWidth),
                      child: RefreshIndicator(
                        onRefresh: _refresh,
                        child: CustomScrollView(
                          key: OnlineEntryScreen.browseList,
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: [
                            SliverPadding(
                              padding: EdgeInsets.all(s.screenMargin),
                              sliver: SliverList.list(
                                children: [
                                  Row(
                                    children: [
                                      BackAction(
                                        key: OnlineEntryScreen.backButton,
                                        onPressed: _step == _Step.browse
                                            ? widget.onBack
                                            : () => _go(_Step.browse),
                                      ),
                                      Expanded(
                                        child: Text(
                                          l.onlineMatch,
                                          style: context.typography.headline,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: s.sm),
                                  Row(
                                    children: [
                                      Flexible(
                                        child: _IdentityChip(
                                          name: profile.name,
                                          gender: profile.gender,
                                          onEdit: state.busy
                                              ? null
                                              : () => setState(
                                                  () => _editing = true,
                                                ),
                                        ),
                                      ),
                                      FriendsButton(
                                        onJoin: (code) => _enter(code: code),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: s.md),
                                  FilledButton.icon(
                                    key: OnlineEntryScreen.quickMatchButton,
                                    onPressed: state.busy || _quickMatchBusy
                                        ? null
                                        : _startQuickMatch,
                                    icon: _quickMatchBusy
                                        ? const CircularProgressIndicator()
                                        : const Icon(Icons.groups),
                                    label: Text(l.onlineQuickMatch),
                                  ),
                                  SizedBox(height: s.xs),
                                  Text(
                                    l.onlineQuickMatchHint,
                                    style: context.typography.caption.copyWith(
                                      color: c.textSecondary,
                                    ),
                                  ),
                                  SizedBox(height: s.md),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: FilledButton.icon(
                                          key: OnlineEntryScreen.hostButton,
                                          style: FilledButton.styleFrom(
                                            minimumSize: const Size.fromHeight(
                                              kMinInteractiveDimension,
                                            ),
                                            // Half-width each: the stock
                                            // 24 dp side padding wrapped
                                            // «Create a room» at 390 dp.
                                            padding: EdgeInsets.symmetric(
                                              horizontal: s.sm,
                                            ),
                                          ),
                                          icon: const Icon(Icons.add),
                                          label: Text(l.onlineCreateRoom),
                                          onPressed: state.busy
                                              ? null
                                              : () {
                                                  ref
                                                      .read(
                                                        metricsClientProvider,
                                                      )
                                                      .record(
                                                        'online_action',
                                                        prop: 'create',
                                                      );
                                                  _go(_Step.create);
                                                },
                                        ),
                                      ),
                                      SizedBox(width: s.sm),
                                      Expanded(
                                        child: OutlinedButton.icon(
                                          key: OnlineEntryScreen.haveCodeButton,
                                          style: OutlinedButton.styleFrom(
                                            minimumSize: const Size.fromHeight(
                                              kMinInteractiveDimension,
                                            ),
                                            // Half-width each: the stock
                                            // 24 dp side padding wrapped
                                            // «Create a room» at 390 dp.
                                            padding: EdgeInsets.symmetric(
                                              horizontal: s.sm,
                                            ),
                                          ),
                                          icon: const Icon(Icons.login),
                                          label: Text(l.onlineRoomCode),
                                          onPressed: state.busy
                                              ? null
                                              : () => _go(_Step.join),
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (_resume != null &&
                                      _step == _Step.browse &&
                                      !state.isInRoom) ...[
                                    SizedBox(height: s.md),
                                    _ResumeBanner(
                                      code: _resume!.code,
                                      onResume: state.busy
                                          ? null
                                          : () => _enter(
                                              code: _resume!.code,
                                              resume: true,
                                            ),
                                      onDiscard: state.busy ? null : _discard,
                                    ),
                                  ],
                                  notice,
                                  SizedBox(height: s.lg),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          l.onlinePublicRooms,
                                          style: context.typography.title,
                                        ),
                                      ),
                                      IconButton(
                                        key: OnlineEntryScreen.browseButton,
                                        tooltip: l.errRetry,
                                        onPressed: _loading ? null : _refresh,
                                        icon: const Icon(Icons.refresh),
                                      ),
                                    ],
                                  ),
                                  Opacity(
                                    opacity: _loading ? 1 : 0,
                                    child: LinearProgressIndicator(
                                      value: _loading ? null : 0,
                                    ),
                                  ),
                                  SizedBox(height: s.sm),
                                  Wrap(
                                    spacing: s.sm,
                                    runSpacing: s.xs,
                                    children: [
                                      ChoiceChip(
                                        key: const ValueKey('rooms_filter_all'),
                                        label: Text(l.onlineRoomsAll),
                                        selected: !_nearlyReadyOnly,
                                        selectedColor: c.accentGold,
                                        labelStyle: context.typography.caption
                                            .copyWith(
                                              color: !_nearlyReadyOnly
                                                  ? c.surfaceBase
                                                  : c.textPrimary,
                                            ),
                                        onSelected: (_) => setState(
                                          () => _nearlyReadyOnly = false,
                                        ),
                                      ),
                                      ChoiceChip(
                                        key: const ValueKey(
                                          'rooms_filter_nearly',
                                        ),
                                        label: Text(l.onlineRoomsNearlyReady),
                                        selected: _nearlyReadyOnly,
                                        selectedColor: c.accentGold,
                                        labelStyle: context.typography.caption
                                            .copyWith(
                                              color: _nearlyReadyOnly
                                                  ? c.surfaceBase
                                                  : c.textPrimary,
                                            ),
                                        onSelected: (_) => setState(
                                          () => _nearlyReadyOnly = true,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // The first read is in flight: the list's
                                  // shape, not an empty gap under the chips.
                                  if (!_everLoaded && !_browseFailed)
                                    const SkeletonRows(),
                                  if (_everLoaded &&
                                      !_browseFailed &&
                                      _nearlyReadyOnly &&
                                      visibleRooms.isEmpty)
                                    _EmptyRooms(
                                      title: l.onlineRoomsNoFilterMatches,
                                    ),
                                  if (_browseFailed &&
                                      error == null &&
                                      _everLoaded)
                                    Text(
                                      l.publicRoomsStale,
                                      key: OnlineEntryScreen.staleNotice,
                                      style: context.typography.body.copyWith(
                                        color: c.textSecondary,
                                      ),
                                    ),
                                  // Nothing has ever loaded: a clear offline
                                  // state with a retry, not a bare line.
                                  if (_browseFailed &&
                                      error == null &&
                                      !_everLoaded)
                                    ConnectionProblem(
                                      message: l.errOffline,
                                      hint: l.publicRoomsUnavailable,
                                      hintKey: OnlineEntryScreen.staleNotice,
                                      onRetry: _loading ? null : _refresh,
                                    ),
                                  // Only after a read that worked: an
                                  // unreachable server is not an empty one.
                                  if (_everLoaded &&
                                      !_browseFailed &&
                                      !_nearlyReadyOnly &&
                                      _rooms.isEmpty)
                                    const NobodyWaitingCard(),
                                ],
                              ),
                            ),
                            // «ليلة الخميس»: the night's own row, first
                            // in the list it belongs to. Nothing on other
                            // days or while the event is off.
                            if (!_rooms.any(
                              (room) => room.thursday && !room.isFull,
                            ))
                              SliverPadding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: s.screenMargin,
                                ),
                                sliver: SliverToBoxAdapter(
                                  child: ThursdayBanner(
                                    onCreate: state.busy
                                        ? null
                                        : () => _enter(
                                            host: true,
                                            thursday: true,
                                          ),
                                  ),
                                ),
                              ),
                            SliverPadding(
                              padding: EdgeInsets.symmetric(
                                horizontal: s.screenMargin,
                              ),
                              sliver: SliverList.builder(
                                itemCount: visibleRooms.length,
                                itemBuilder: (_, index) {
                                  final room = visibleRooms[index];
                                  return _PublicRoomTile(
                                    key: ValueKey('public_room_${room.code}'),
                                    room: room,
                                    onTap: state.busy || room.isFull
                                        ? null
                                        : () {
                                            ref
                                                .read(metricsClientProvider)
                                                .record(
                                                  'online_action',
                                                  prop: 'join_public',
                                                );
                                            unawaited(_enter(code: room.code));
                                          },
                                  );
                                },
                              ),
                            ),
                            // Phase 108: after the room list, never in the
                            // create panel beside its button.
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: s.screenMargin,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    // An in-list card after the rooms, away
                                    // from the create and join buttons.
                                    const NativeAdCard(
                                      placement: NativePlacement.onlineHub,
                                    ),
                                    FriendsStrip(
                                      onJoin: (code) => _enter(code: code),
                                    ),
                                    const CasebookEntry(),
                                    const WaitingBanner(
                                      placement: BannerPlacement.onlineHub,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  RoomSettingsPanel(
                    visible: _step == _Step.create,
                    snapshot: GameSnapshot(
                      public: const PublicMatchView(
                        phase: GamePhase.setup,
                        dayNumber: 0,
                        players: [],
                      ),
                      room: _room,
                      settings: settingsFromJson(_settings),
                    ),
                    transport: null,
                    onClose: () => _go(_Step.browse),
                    onChanged: ({visibility, title, settings}) => setState(() {
                      if (settings != null) _settings.addAll(settings);
                      _room = _room.copyWith(
                        visibility: visibility,
                        title: title,
                        maxPlayers: _settings['maxPlayers'] as int,
                        voice: _settings['voice'] as bool,
                        muteAllAtNight: _settings['muteAllAtNight'] as bool,
                        scenarioCode:
                            _settings['scenarioCode'] as String? ?? 'classic',
                        presentationPack:
                            _settings['presentationPack'] as String? ??
                            'classic',
                        narratorPack:
                            _settings['narratorPack'] as String? ?? 'classic',
                      );
                    }),
                    footer: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        notice,
                        FilledButton.icon(
                          key: const ValueKey('online_create_confirm'),
                          icon: const Icon(Icons.add),
                          onPressed: state.busy
                              ? null
                              : () => _enter(host: true),
                          label: Text(l.onlineCreateRoom),
                        ),
                      ],
                    ),
                  ),
                  if (_step == _Step.join)
                    Positioned.fill(
                      child: Stack(
                        children: [
                          ModalBarrier(
                            color: c.surfaceBase.withValues(
                              alpha: OnlineEntryTokens.sheetScrimOpacity,
                            ),
                            dismissible: true,
                            onDismiss: () => _go(_Step.browse),
                          ),
                          Align(
                            alignment: AlignmentDirectional.bottomCenter,
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: s.maxContentWidth,
                              ),
                              child: Material(
                                color: c.surfaceRaised,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(context.radii.card),
                                  ),
                                  side: BorderSide(color: c.borderSubtle),
                                ),
                                child: SafeArea(
                                  child: Padding(
                                    padding: EdgeInsets.fromLTRB(
                                      s.screenMargin,
                                      s.md,
                                      s.screenMargin,
                                      s.screenMargin,
                                    ),
                                    child: _JoinCodeSheetBody(
                                      controller: _code,
                                      error: error,
                                      busy: state.busy,
                                      onChanged: () => setState(() {}),
                                      onClose: () => _go(_Step.browse),
                                      onJoin: () {
                                        ref
                                            .read(metricsClientProvider)
                                            .record(
                                              'online_action',
                                              prop: 'join_code',
                                            );
                                        unawaited(_enter());
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The body of the «ادخل بكود» sheet (#u6).
///
/// The field and its button are the only things this sheet is for, so they are
/// the only things that may not leave the screen. With the keyboard up on a
/// phone on its side the room left above it is under 200dp: there the title row
/// folds away, and the field, the button and the close control share one line,
/// instead of the stack overflowing under the keys.
class _JoinCodeSheetBody extends StatelessWidget {
  final TextEditingController controller;
  final String? error;
  final bool busy;
  final VoidCallback onChanged;
  final VoidCallback onClose;
  final VoidCallback onJoin;

  const _JoinCodeSheetBody({
    required this.controller,
    required this.error,
    required this.busy,
    required this.onChanged,
    required this.onClose,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = context.spacing;
    final c = context.colors;
    final valid = RegExp(r'^[A-Za-z0-9]{6}$').hasMatch(controller.text.trim());
    final canJoin = !busy && valid;
    final compact =
        MediaQuery.sizeOf(context).height <
        OnlineEntryTokens.compactSheetScreenHeight;

    final closeButton = IconButton(
      key: OnlineEntryScreen.closeCodeButton,
      onPressed: onClose,
      icon: const Icon(Icons.close),
      tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
    );
    final field = TextField(
      key: OnlineEntryScreen.codeField,
      controller: controller,
      maxLength: 6,
      textCapitalization: TextCapitalization.characters,
      // A pasted « k7m2qp » used to lose its last letter to the space and
      // leave «انضم» disabled with no reason given.
      inputFormatters: const [RoomCodeFormatter()],
      textDirection: TextDirection.ltr,
      onChanged: (_) => onChanged(),
      onSubmitted: (_) {
        if (canJoin) onJoin();
      },
      scrollPadding: EdgeInsets.all(s.xl),
      decoration: InputDecoration(
        labelText: l.onlineRoomCode,
        hintText: l.onlineRoomCodeHint,
        // A counter is one more line under the field; it is not worth the
        // height on a short screen.
        counterText: compact ? '' : null,
      ),
    );
    final errorText = error == null
        ? null
        : Text(
            error!,
            key: OnlineEntryScreen.errorText,
            style: context.typography.body.copyWith(color: c.accentCrimson),
          );
    final joinButton = FilledButton.icon(
      key: OnlineEntryScreen.joinButton,
      icon: const Icon(Icons.login),
      label: Text(l.onlineJoinRoom),
      onPressed: canJoin ? onJoin : null,
    );

    if (compact) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (errorText != null) ...[errorText, SizedBox(height: s.xs)],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: field),
              SizedBox(width: s.sm),
              Padding(
                padding: EdgeInsets.only(top: s.xs),
                child: joinButton,
              ),
              closeButton,
            ],
          ),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(l.onlineRoomCode, style: context.typography.title),
            ),
            closeButton,
          ],
        ),
        SizedBox(height: s.sm),
        field,
        SizedBox(height: s.sm),
        if (errorText != null) errorText,
        joinButton,
      ],
    );
  }
}

/// The player the room will see, and the one tap that changes it.
class _IdentityChip extends StatelessWidget {
  final String name;
  final PlayerGender gender;
  final VoidCallback? onEdit;
  const _IdentityChip({
    required this.name,
    required this.gender,
    required this.onEdit,
  });

  static const Key chipKey = ValueKey('online_identity');

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = context.spacing;
    final l = context.l10n;
    final radius = BorderRadius.circular(context.radii.button);
    return Material(
      color: c.surfaceRaised,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: c.borderSubtle),
      ),
      child: InkWell(
        key: chipKey,
        borderRadius: radius,
        onTap: onEdit,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: s.xs,
              end: s.sm,
              top: s.xs,
              bottom: s.xs,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PlayerAvatar(
                  name: name,
                  gender: gender,
                  diameter: kListAvatarDiameter,
                ),
                SizedBox(width: s.sm),
                Flexible(
                  child: Text(
                    l.onlinePlayingAs(name),
                    style: context.typography.body.copyWith(
                      color: c.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: s.sm),
                Tooltip(
                  message: l.profileEdit,
                  child: Icon(
                    Icons.edit_outlined,
                    size: s.md + s.xs,
                    color: c.accentGold,
                    semanticLabel: l.profileEdit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// An empty list that says what to do next, instead of a bare sentence.
class _ResumeBanner extends StatelessWidget {
  final String code;
  final VoidCallback? onResume;
  final VoidCallback? onDiscard;

  const _ResumeBanner({
    required this.code,
    required this.onResume,
    required this.onDiscard,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = context.spacing;
    final l = context.l10n;
    return Material(
      color: c.surfaceRaised,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.radii.card),
        side: BorderSide(color: c.accentGold),
      ),
      child: Padding(
        padding: EdgeInsets.all(s.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.history, color: c.accentGold),
                SizedBox(width: s.sm),
                Expanded(
                  child: Text(
                    '${l.onlineRoomCode} · $code',
                    style: context.typography.body,
                  ),
                ),
                FilledButton(
                  key: OnlineEntryScreen.resumeButton,
                  onPressed: onResume,
                  child: Text(l.resumeAction),
                ),
              ],
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                key: OnlineEntryScreen.discardButton,
                onPressed: onDiscard,
                child: Text(l.onlineDiscardResume),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyRooms extends StatelessWidget {
  final String title;
  const _EmptyRooms({required this.title});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = context.spacing;
    return MafiaPanel(
      margin: EdgeInsets.only(top: s.md),
      padding: EdgeInsets.all(s.md),
      child: Row(
        children: [
          Icon(Icons.meeting_room_outlined, color: c.accentGold),
          SizedBox(width: s.sm),
          Expanded(child: Text(title, style: context.typography.body)),
        ],
      ),
    );
  }
}

/// One public room: its name, seats taken of seats offered, and what it is
/// waiting for. Nothing private — no names, no host, no roles.
class _PublicRoomTile extends StatelessWidget {
  final PublicRoom room;
  final VoidCallback? onTap;
  const _PublicRoomTile({super.key, required this.room, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.colors;
    final spacing = context.spacing;
    final status = room.waiting
        ? l.publicRoomWaitingStatus
        : room.isFull
        ? l.publicRoomFullStatus
        : room.missingToStart > 0 && room.missingToStart <= 2
        ? l.onlineRoomsNearlyReady
        : room.missingToStart > 0
        ? l.publicRoomMissing(room.missingToStart)
        : l.publicRoomReady;
    return Padding(
      padding: EdgeInsets.only(top: spacing.sm),
      child: Material(
        type: MaterialType.transparency,
        child: MafiaPanel(
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: spacing.md),
            enabled: onTap != null,
            title: Text(
              room.waiting
                  ? l.publicRoomWaitingTitle
                  : (room.title ?? '').trim().isEmpty
                  ? l.onlineUntitledRoom
                  : room.title!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.typography.body,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  status,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.typography.caption.copyWith(
                    color: room.isFull ? c.textMuted : c.textSecondary,
                  ),
                ),
                if (!room.waiting && !room.isFull) ...[
                  SizedBox(height: spacing.xs),
                  // How close the room is to the start minimum, at a glance.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(context.radii.button),
                    child: LinearProgressIndicator(
                      key: ValueKey('public_room_bar_${room.code}'),
                      minHeight: OnlineEntryTokens.seatBarHeight,
                      value: room.minPlayers <= 0
                          ? 1
                          : (room.players / room.minPlayers).clamp(0.0, 1.0),
                      color: room.missingToStart <= 0
                          ? c.accentGold
                          : c.textSecondary,
                      backgroundColor: c.borderSubtle,
                    ),
                  ),
                ],
              ],
            ),
            leading: Tooltip(
              message: room.voice ? l.onlineRoomVoiceOn : l.onlineRoomVoiceOff,
              child: Icon(
                room.waiting
                    ? Icons.hourglass_empty
                    : room.voice
                    ? Icons.mic_none
                    : Icons.mic_off,
                color: c.accentGold,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.sm,
                    vertical: spacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: c.surfaceBase,
                    borderRadius: BorderRadius.circular(context.radii.button),
                    border: Border.all(color: c.borderSubtle),
                  ),
                  child: Text(
                    '${room.players}/${room.capacity}',
                    style: context.typography.caption.copyWith(
                      color: c.accentGold,
                    ),
                  ),
                ),
                if (!room.isFull) ...[
                  SizedBox(width: spacing.xs),
                  const Icon(Icons.chevron_right),
                ],
              ],
            ),
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}
