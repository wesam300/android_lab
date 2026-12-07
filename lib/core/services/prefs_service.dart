import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../models/app_settings.dart';
import 'key_value_store.dart';

/// Typed access to the persisted settings of the app.
///
/// Android counterpart: `SharedPreferences` combined with the default
/// resources from `res/values/strings.xml`.
abstract class PrefsService {
  PrefsService(this.store);

  final KeyValueStore store;

  // --- strings.xml style defaults -----------------------------------------

  String get students => store.getString(AppConstants.keyStudents) ?? AppConstants.defaultStudents;

  Future<void> setStudents(String value) => store.setString(AppConstants.keyStudents, value);

  String get groupNumber =>
      store.getString(AppConstants.keyGroupNumber) ?? AppConstants.defaultGroupNumber;

  Future<void> setGroupNumber(String value) =>
      store.setString(AppConstants.keyGroupNumber, value);

  String get githubUrl =>
      store.getString(AppConstants.keyGithubUrl) ?? AppConstants.defaultGithubUrl;

  Future<void> setGithubUrl(String value) =>
      store.setString(AppConstants.keyGithubUrl, value);

  AppSettings loadSettings() => AppSettings(
        students: students,
        groupNumber: groupNumber,
        githubUrl: githubUrl,
      );

  Future<void> saveSettings(AppSettings settings) async {
    await setStudents(settings.students);
    await setGroupNumber(settings.groupNumber);
    await setGithubUrl(settings.githubUrl);
  }

  // --- theme & locale ------------------------------------------------------

  /// `null` means "follow the device", i.e. `ThemeMode.system`.
  ThemeMode get themeMode {
    final String? raw = store.getString(AppConstants.keyThemeMode);
    return ThemeMode.values.firstWhere(
      (ThemeMode mode) => mode.name == raw,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) =>
      store.setString(AppConstants.keyThemeMode, mode.name);

  /// `null` means "follow the device language" (`Locale?` passed to MaterialApp).
  Locale? get locale {
    final String? code = store.getString(AppConstants.keyLocale);
    if (code == null || code.isEmpty) return null;
    return Locale(code);
  }

  Future<void> setLocale(Locale? locale) =>
      store.setString(AppConstants.keyLocale, locale?.languageCode ?? '');

  // --- generic key/value helpers (Lab 5 & Lab 6) ---------------------------

  String? readString(String key) => store.getString(key);

  Future<void> writeString(String key, String value) => store.setString(key, value);

  Future<void> removeKey(String key) => store.remove(key);

  // --- home screen bookkeeping --------------------------------------------

  String visitedKey(String labId) => 'visited_$labId';

  bool isLabVisited(String labId) => store.getBool(visitedKey(labId)) ?? false;

  Future<void> markLabVisited(String labId) => store.setBool(visitedKey(labId), true);

  Future<void> resetToDefaults() async {
    await store.remove(AppConstants.keyStudents);
    await store.remove(AppConstants.keyGroupNumber);
    await store.remove(AppConstants.keyGithubUrl);
    await store.remove(AppConstants.keyThemeMode);
    await store.remove(AppConstants.keyLocale);
  }
}

/// Default implementation of [PrefsService].
class SharedPrefsService extends PrefsService {
  SharedPrefsService(super.store);
}
