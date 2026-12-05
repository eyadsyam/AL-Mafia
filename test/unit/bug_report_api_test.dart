import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mafia_master/app/app_build.dart';
import 'package:mafia_master/transport/bug_report_api.dart';

const _url = 'http://localhost:5678/webhook/mafia/bug-report';
const _report = BugReport(
  text: '  اللعبة بتقفل بالليل ',
  email: ' player+test@example.com ',
  mode: BugReportMode.online,
  phase: BugReportPhase.night,
  roomCode: ' A1B2 ',
  device: 'Web · Chrome',
  os: 'Android 15',
  screen: '390x844',
  language: 'ar',
);

void main() {
  test(
    'POSTs the reference JSON contract and returns the accepted ID',
    () async {
      final client = MockClient((request) async {
        expect(request.url, Uri.parse(_url));
        expect(request.method, 'POST');
        expect(request.headers['content-type'], startsWith('application/json'));
        expect(jsonDecode(request.body), {
          'text': 'اللعبة بتقفل بالليل',
          'email': 'player+test@example.com',
          'mode': 'online',
          'phase': 'night',
          'room_code': 'A1B2',
          'device': 'Web · Chrome',
          'os': 'Android 15',
          'screen': '390x844',
          'language': 'ar',
          'app_version': '$kAppVersion+$kAppBuildNumber',
        });
        return http.Response('{"ok":true,"report_id":"MM-261204-42"}', 200);
      });
      final api = BugReportApi(client, webhookUrl: _url);
      expect(await api.submit(_report), 'MM-261204-42');
    },
  );

  test('decodes the webhook Arabic validation error from UTF-8', () async {
    final client = MockClient((_) async {
      return http.Response.bytes(
        utf8.encode(
          jsonEncode({'ok': false, 'error': bugReportShortTextError}),
        ),
        400,
      );
    });
    final api = BugReportApi(client, webhookUrl: _url);
    await expectLater(
      api.submit(_report),
      throwsA(
        isA<BugReportValidationException>().having(
          (error) => error.message,
          'message',
          bugReportShortTextError,
        ),
      ),
    );
  });

  test('rejects a response without a report ID', () async {
    final client = MockClient((_) async => http.Response('{"ok":true}', 200));
    final api = BugReportApi(client, webhookUrl: _url);
    await expectLater(api.submit(_report), throwsFormatException);
  });
}
