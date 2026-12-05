import 'dart:ui';

import 'package:web/web.dart' as web;

Size bugReportScreenSize(Display display) {
  final screen = web.window.screen;
  return Size(screen.width.toDouble(), screen.height.toDouble());
}
