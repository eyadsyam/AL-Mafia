import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../transport/account_auth.dart' show AccountProfile;
import '../../transport/bug_report_api.dart';
import '../account/account_sheet.dart' show accountProfileProvider;
import '../l10n_ext.dart';
import '../theme/design_tokens.dart';
import '../theme/mafia_theme.dart';
import '../widgets/deck/deck_buttons.dart';
import 'bug_report_device.dart';
import 'bug_report_screen_size.dart'
    if (dart.library.js_interop) 'bug_report_screen_size_web.dart';
import 'feedback_api.dart';

Future<void> showBugReportSheet(
  BuildContext context, {
  required BugReportPhase initialPhase,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => BugReportSheet(initialPhase: initialPhase),
);

class BugReportSheet extends ConsumerStatefulWidget {
  const BugReportSheet({required this.initialPhase, super.key});

  final BugReportPhase initialPhase;

  static const descriptionKey = ValueKey('bug_report_description');
  static const emailKey = ValueKey('bug_report_email');
  static const sendKey = ValueKey('bug_report_send');

  @override
  ConsumerState<BugReportSheet> createState() => _BugReportSheetState();
}

class _BugReportSheetState extends ConsumerState<BugReportSheet> {
  final _description = TextEditingController();
  final _email = TextEditingController();
  final _roomCode = TextEditingController();
  late BugReportPhase _phase = widget.initialPhase;
  BugReportMode _mode = BugReportMode.table;
  bool _editedEmail = false;
  bool _sending = false;
  String? _descriptionError;
  String? _emailError;
  String? _submitError;
  String? _reportId;

  @override
  void initState() {
    super.initState();
    _prefillEmail(ref.read(accountProfileProvider).valueOrNull);
  }

  void _prefillEmail(AccountProfile? profile) {
    if (!_editedEmail && profile != null) {
      _email.text = profile.signedIn ? profile.email ?? '' : '';
    }
  }

  @override
  void dispose() {
    _description.dispose();
    _email.dispose();
    _roomCode.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_sending) return;
    final l = context.l10n;
    final text = _description.text.trim();
    final email = _email.text.trim();
    setState(() {
      _descriptionError = switch (text.length) {
        < bugReportMinLength => l.bugReportTooShort,
        > bugReportMaxLength => l.bugReportTooLong,
        _ => null,
      };
      _emailError = bugReportEmailPattern.hasMatch(email)
          ? null
          : l.bugReportInvalidEmail;
      _submitError = null;
    });
    if (_descriptionError != null || _emailError != null) return;

    FocusScope.of(context).unfocus();
    final language = Localizations.localeOf(context).toLanguageTag();
    final size = bugReportScreenSize(View.of(context).display);
    final screen = '${size.width.round()}x${size.height.round()}';
    final api = ref.read(bugReportApiProvider);
    setState(() => _sending = true);
    try {
      final device = await collectBugReportDevice().onError(
        (error, stack) => (device: 'unknown', os: 'unknown'),
      );
      if (!mounted) return;
      final id = await api.submit(
        BugReport(
          text: text,
          email: email,
          mode: _mode,
          phase: _phase,
          roomCode: _roomCode.text,
          device: device.device,
          os: device.os,
          screen: screen,
          language: language,
        ),
      );
      if (mounted) setState(() => _reportId = id);
    } on BugReportValidationException catch (error) {
      if (!mounted) return;
      setState(() {
        switch (error.message) {
          case bugReportShortTextError:
            _descriptionError = error.message;
          case bugReportInvalidEmailError:
            _emailError = error.message;
          default:
            _submitError = error.message;
        }
      });
    } catch (_) {
      if (mounted) setState(() => _submitError = context.l10n.bugReportRetry);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  String _phaseLabel(BugReportPhase phase) => switch (phase) {
    BugReportPhase.setup => context.l10n.bugReportPhaseSetup,
    BugReportPhase.night => context.l10n.bugReportPhaseNight,
    BugReportPhase.day => context.l10n.bugReportPhaseDay,
    BugReportPhase.vote => context.l10n.bugReportPhaseVote,
    BugReportPhase.end => context.l10n.bugReportPhaseEnd,
    BugReportPhase.store => context.l10n.bugReportPhaseStore,
    BugReportPhase.settings => context.l10n.bugReportPhaseSettings,
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = context.spacing;
    final type = context.typography;
    final id = _reportId;
    ref.listen(accountProfileProvider, (_, next) {
      if (!_sending) _prefillEmail(next.valueOrNull);
    });
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(s.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: FeedbackTokens.sheetMaxWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.bugReportTitle, style: type.headline),
                  SizedBox(height: s.xs),
                  if (id != null) ...[
                    Semantics(
                      liveRegion: true,
                      container: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(l.bugReportThanks, style: type.body),
                          SizedBox(height: s.sm),
                          Text(l.bugReportNumber, style: type.caption),
                          SelectionArea(
                            child: Text(
                              id,
                              textDirection: TextDirection.ltr,
                              textAlign: TextAlign.start,
                              style: type.headline,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: s.md),
                    BoneButton(
                      label: l.feedbackDone,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ] else ...[
                    Text(l.bugReportIntro, style: type.body),
                    SizedBox(height: s.md),
                    TextField(
                      key: BugReportSheet.descriptionKey,
                      controller: _description,
                      enabled: !_sending,
                      minLines: BugReportTokens.descriptionMinLines,
                      maxLines: BugReportTokens.descriptionMaxLines,
                      maxLength: bugReportMaxLength,
                      decoration: InputDecoration(
                        labelText: l.bugReportDescription,
                        alignLabelWithHint: true,
                        errorText: _descriptionError,
                        errorMaxLines: BugReportTokens.descriptionMinLines,
                      ),
                      onChanged: (_) {
                        if (_descriptionError != null) {
                          setState(() => _descriptionError = null);
                        }
                      },
                    ),
                    SizedBox(height: s.xs),
                    TextField(
                      key: BugReportSheet.emailKey,
                      controller: _email,
                      enabled: !_sending,
                      keyboardType: TextInputType.emailAddress,
                      textDirection: TextDirection.ltr,
                      autofillHints: const [AutofillHints.email],
                      decoration: InputDecoration(
                        labelText: l.bugReportEmail,
                        errorText: _emailError,
                      ),
                      onChanged: (_) {
                        _editedEmail = true;
                        if (_emailError != null) {
                          setState(() => _emailError = null);
                        }
                      },
                    ),
                    SizedBox(height: s.sm),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<BugReportMode>(
                            initialValue: _mode,
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: l.bugReportMode,
                            ),
                            items: [
                              DropdownMenuItem(
                                value: BugReportMode.table,
                                child: Text(l.bugReportModeTable),
                              ),
                              DropdownMenuItem(
                                value: BugReportMode.online,
                                child: Text(l.bugReportModeOnline),
                              ),
                            ],
                            onChanged: _sending
                                ? null
                                : (mode) => setState(() => _mode = mode!),
                          ),
                        ),
                        SizedBox(width: s.sm),
                        Expanded(
                          child: DropdownButtonFormField<BugReportPhase>(
                            initialValue: _phase,
                            isExpanded: true,
                            decoration: InputDecoration(
                              labelText: l.bugReportPhase,
                            ),
                            items: [
                              for (final phase in BugReportPhase.values)
                                DropdownMenuItem(
                                  value: phase,
                                  child: Text(
                                    _phaseLabel(phase),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                            onChanged: _sending
                                ? null
                                : (phase) => setState(() => _phase = phase!),
                          ),
                        ),
                      ],
                    ),
                    if (_mode == BugReportMode.online) ...[
                      SizedBox(height: s.sm),
                      TextField(
                        controller: _roomCode,
                        enabled: !_sending,
                        textDirection: TextDirection.ltr,
                        maxLength: bugReportRoomCodeMaxLength,
                        decoration: InputDecoration(
                          labelText: l.bugReportRoomCode,
                          counterText: '',
                        ),
                      ),
                    ],
                    if (_submitError case final error?) ...[
                      SizedBox(height: s.sm),
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          error,
                          style: type.bodySmall.copyWith(
                            color: context.colors.accentCrimson,
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: s.md),
                    BoneButton(
                      key: BugReportSheet.sendKey,
                      label: _sending ? l.bugReportSending : l.bugReportSend,
                      onPressed: _sending ? null : _send,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
