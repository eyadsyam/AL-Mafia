/// This build's number: the part after the `+` in `pubspec.yaml`'s `version`
/// (Android's `versionCode`, and the number the web bundle is stamped with).
///
/// Kept here as a constant because the app has no package-info plugin and the
/// minimum-build check (`update_gate.dart`) must work in every build. A test
/// (`test/widget/update_gate_test.dart`) reads `pubspec.yaml` and fails if the two
/// drift, so bumping the version means bumping this in the same commit.
const int kAppBuildNumber = 23;

/// The release version sent with diagnostic reports.
const String kAppVersion = '1.7.0';
