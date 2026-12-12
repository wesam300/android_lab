import 'package:flutter/material.dart';

/// Structural constants of the app.
///
/// NOTE: every *user visible* text lives in `lib/l10n/*.arb`
/// (the Flutter counterpart of Android's `res/values/strings.xml`).
/// This class only holds non-translatable values: route paths, the
/// `MethodChannel` name and the `SharedPreferences` keys/defaults.
abstract final class AppConstants {
  /// Channel used for native Android calls (FLAG_SECURE in MainActivity.kt).
  /// Android counterpart: `MethodChannel` between Flutter and the Activity.
  static const String methodChannelName = 'android_labs_hub/main';

  /// `MethodChannel` method that toggles FLAG_SECURE on the window.
  static const String methodSetSecure = 'setSecure';

  // ---------------------------------------------------------------------------
  // SharedPreferences keys (Android: the same XML key/value store).
  // ---------------------------------------------------------------------------
  static const String keyStudents = 'students';
  static const String keyGroupNumber = 'groupNumber';
  static const String keyGithubUrl = 'githubUrl';
  static const String keyThemeMode = 'themeMode';
  static const String keyLocale = 'locale';

  /// Shared by Lab 5 (Passview field) and Lab 6 (locked data entry form).
  static const String keyPassword = 'password';
  static const String keyProfileName = 'profileName';
  static const String keyProfileAge = 'profileAge';
  static const String keyProfileCity = 'profileCity';
  static const String keyConfidential = 'confidentialInfo';
  static const String keyLab6ExtraKey = 'lab6ExtraKey';
  static const String keyLab6ExtraValue = 'lab6ExtraValue';

  /// Placeholder defaults, editable from the Settings screen.
  static const String defaultStudents = 'Student A, Student B, Student C';
  static const String defaultGroupNumber = '00';
  static const String defaultGithubUrl = 'https://github.com/flutter/flutter';
  static const String defaultPassword = 'admin';

  /// Lab 5 file, written into the app-private directory.
  /// Android counterpart: `context.openFileOutput("test.txt", MODE_PRIVATE)`.
  static const String testFileName = 'test.txt';

  /// Lab 6 database + table (mirror of the DbHelper constants).
  static const String dbName = 'peopleListDB.db';
  static const String tableName = 'peopleList';
  static const int dbVersion = 1;

  /// Minimum touch target recommended by Material Design / Android.
  static const double minTouchTarget = 48;
}

/// Route paths - the Flutter counterpart of the activities registered in
/// `AndroidManifest.xml`.
abstract final class Routes {
  static const String home = '/';
  static const String settings = '/settings';

  static const String lab2 = '/lab2';
  static const String lab2Success = '/lab2/success';
  static const String lab2Study = '/lab2/study';

  static const String lab3 = '/lab3';
  static const String lab3Study = '/lab3/study';

  static const String lab4 = '/lab4';
  static const String lab4Screen2 = '/lab4/screen2';
  static const String lab4Screen3 = '/lab4/screen3';
  static const String lab4Study = '/lab4/study';

  static const String lab5 = '/lab5';
  static const String lab5Study = '/lab5/study';

  static const String lab6 = '/lab6';
  static const String lab6Study = '/lab6/study';
}

/// Helper for building [BoxDecoration] gradients used by the home cards.
Gradient appGradient(Color from, Color to) => LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[from, to],
    );
