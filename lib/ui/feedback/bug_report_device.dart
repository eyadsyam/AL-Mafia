import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

Future<({String device, String os})> collectBugReportDevice() async {
  final info = DeviceInfoPlugin();
  if (kIsWeb) {
    final browser = await info.webBrowserInfo;
    final agent = browser.userAgent ?? '';
    final os = RegExp(
      r'Android [\d.]+|(?:iPhone )?OS [\d_]+|Windows NT [\d.]+|Mac OS X [\d_]+',
    ).firstMatch(agent)?.group(0)?.replaceAll('_', '.');
    final version = RegExp(
      r'(?:Edg(?:A|iOS)?|OPR|(?:Chrome|Chromium|CriOS)|(?:Firefox|FxiOS)|Version)/[\d.]+',
    ).allMatches(agent).map((match) => match.group(0)!).lastOrNull;
    return (
      device: 'Web · ${version ?? browser.browserName.name}',
      os: os ?? browser.platform ?? 'unknown',
    );
  }
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      final android = await info.androidInfo;
      return (
        device: '${android.manufacturer} ${android.model}',
        os: 'Android ${android.version.release}',
      );
    case TargetPlatform.iOS:
      final ios = await info.iosInfo;
      return (
        device: ios.utsname.machine,
        os: '${ios.systemName} ${ios.systemVersion}',
      );
    case TargetPlatform.macOS:
      final mac = await info.macOsInfo;
      return (device: mac.model, os: 'macOS ${mac.osRelease}');
    case TargetPlatform.windows:
      final windows = await info.windowsInfo;
      return (device: 'PC', os: windows.productName);
    case TargetPlatform.linux:
      final linux = await info.linuxInfo;
      return (device: 'PC', os: linux.prettyName);
    case TargetPlatform.fuchsia:
      return (device: 'unknown', os: 'fuchsia');
  }
}
