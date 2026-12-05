import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mafia_master/transport/account_auth.dart';
import 'package:mafia_master/transport/bug_report_api.dart';
import 'package:mafia_master/ui/account/account_sheet.dart';
import 'package:mafia_master/ui/feedback/bug_report_sheet.dart';
import 'package:mafia_master/ui/feedback/feedback_api.dart';

import '../support/localized.dart';

final _description = find.byKey(BugReportSheet.descriptionKey);
final _email = find.byKey(BugReportSheet.emailKey);
final _send = find.byKey(BugReportSheet.sendKey);
const _reportedText = 'اللعبة بتقفل لما الحارس يختار حد بالليل';

Future<void> _open(
  WidgetTester tester,
  Future<http.Response> Function(http.Request) send,
) async {
  const deviceInfo = MethodChannel('dev.fluttercommunity.plus/device_info');
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(deviceInfo, (_) async => null);
  addTearDown(() => messenger.setMockMethodCallHandler(deviceInfo, null));
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        accountProfileProvider.overrideWith(
          (_) => Stream.value(AccountProfile.guest),
        ),
        bugReportApiProvider.overrideWithValue(
          BugReportApi(
            MockClient(send),
            webhookUrl: 'http://localhost:5678/webhook/mafia/bug-report',
          ),
        ),
      ],
      child: localizedApp(
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showBugReportSheet(
                context,
                initialPhase: BugReportPhase.settings,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Future<void> _submit(
  WidgetTester tester,
  String description,
  String email,
) async {
  await tester.enterText(_description, description);
  await tester.enterText(_email, email);
  await tester.ensureVisible(_send);
  await tester.tap(_send);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('short text and invalid email show Arabic field errors', (
    tester,
  ) async {
    var requests = 0;
    await _open(tester, (_) async {
      requests++;
      return http.Response('', 500);
    });
    await _submit(tester, 'قصير', 'no-mail');
    expect(requests, 0);
    expect(find.text(arStrings.bugReportTooShort), findsOneWidget);
    expect(find.text(arStrings.bugReportInvalidEmail), findsOneWidget);
  });

  testWidgets('success shows the returned report ID', (tester) async {
    await _open(tester, (request) async {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      expect(body['phase'], 'settings');
      expect(body['mode'], 'table');
      expect(body['room_code'], '');
      return http.Response('{"ok":true,"report_id":"MM-261204-42"}', 200);
    });
    await _submit(tester, _reportedText, 'player@example.com');
    expect(find.text('MM-261204-42'), findsOneWidget);
    expect(find.text(arStrings.bugReportThanks), findsOneWidget);
  });

  testWidgets('webhook validation is shown verbatim on the email field', (
    tester,
  ) async {
    await _open(tester, (_) async {
      return http.Response.bytes(
        utf8.encode(
          jsonEncode({'ok': false, 'error': bugReportInvalidEmailError}),
        ),
        400,
      );
    });
    await _submit(tester, _reportedText, 'player@example.com');
    expect(
      tester.widget<TextField>(_email).decoration!.errorText,
      bugReportInvalidEmailError,
    );
  });

  testWidgets('network error preserves the draft and lets the player retry', (
    tester,
  ) async {
    var attempts = 0;
    await _open(tester, (_) async {
      if (++attempts == 1) throw http.ClientException('Network unavailable');
      return http.Response('{"ok":true,"report_id":"MM-261204-43"}', 200);
    });
    await _submit(tester, _reportedText, 'player@example.com');
    expect(find.text(arStrings.bugReportRetry), findsOneWidget);
    expect(
      tester.widget<TextField>(_description).controller!.text,
      _reportedText,
    );
    expect(
      tester.widget<TextField>(_email).controller!.text,
      'player@example.com',
    );
    await tester.ensureVisible(_send);
    await tester.tap(_send);
    await tester.pumpAndSettle();
    expect(find.text('MM-261204-43'), findsOneWidget);
    expect(attempts, 2);
  });
}
