import 'dart:convert';

import 'package:http/http.dart' as http;

import '../app/app_build.dart';
import '../ui/theme/design_tokens.dart';

const bugReportWebhookUrl = String.fromEnvironment('BUG_REPORT_WEBHOOK_URL');

enum BugReportMode { table, online }

enum BugReportPhase { setup, night, day, vote, end, store, settings }

const bugReportMinLength = 10;
const bugReportMaxLength = 1500;
const bugReportRoomCodeMaxLength = 12;
final bugReportEmailPattern = RegExp(
  r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
);

const bugReportShortTextError =
    'اكتب المشكلة بتفاصيل أكتر (10 حروف على الأقل).';
const bugReportInvalidEmailError = 'الإيميل مش مكتوب صح.';

class BugReport {
  const BugReport({
    required this.text,
    required this.email,
    required this.mode,
    required this.phase,
    required this.roomCode,
    required this.device,
    required this.os,
    required this.screen,
    required this.language,
  });

  final String text;
  final String email;
  final BugReportMode mode;
  final BugReportPhase phase;
  final String roomCode;
  final String device;
  final String os;
  final String screen;
  final String language;

  Map<String, String> toJson() => {
    'text': text.trim(),
    'email': email.trim(),
    'mode': mode.name,
    'phase': phase.name,
    'room_code': mode == BugReportMode.online ? roomCode.trim() : '',
    'app_version': '$kAppVersion+$kAppBuildNumber',
    'device': device,
    'os': os,
    'screen': screen,
    'language': language,
  };
}

class BugReportValidationException implements Exception {
  const BugReportValidationException(this.message);

  final String message;
}

class BugReportApi {
  const BugReportApi(this._client, {required this.webhookUrl});

  BugReportApi.configured()
    : this(http.Client(), webhookUrl: bugReportWebhookUrl);

  final http.Client _client;
  final String webhookUrl;

  void close() => _client.close();

  Future<String> submit(BugReport report) async {
    final uri = Uri.tryParse(webhookUrl);
    if (uri == null ||
        !uri.hasAuthority ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      throw const FormatException('Bug report webhook URL is unavailable.');
    }
    final response = await _client
        .post(
          uri,
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode(report.toJson()),
        )
        .timeout(BugReportTokens.requestTimeout);
    final body = jsonDecode(utf8.decode(response.bodyBytes));
    if (body is Map<String, dynamic>) {
      final error = body['error'];
      if (response.statusCode == 400 && error is String && error.isNotEmpty) {
        throw BugReportValidationException(error);
      }
      final id = body['report_id'];
      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          body['ok'] == true &&
          id is String &&
          id.startsWith('MM-')) {
        return id;
      }
    }
    throw const FormatException('Unexpected bug report webhook response.');
  }
}
