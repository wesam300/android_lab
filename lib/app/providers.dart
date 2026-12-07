import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/models/app_settings.dart';
import '../core/services/file_service.dart';
import '../core/services/key_value_store.dart';
import '../core/services/password_service.dart';
import '../core/services/prefs_service.dart';
import '../core/services/screenshot_guard.dart';
import 'router.dart';

/// Backing store for `SharedPreferences`.
///
/// Defaults to an in-memory store so unit tests never need real storage;
/// `main()` overrides it with the real [SharedPreferencesStore].
final Provider<KeyValueStore> keyValueStoreProvider =
    Provider<KeyValueStore>((ref) => MemoryKeyValueStore());

final Provider<PrefsService> prefsServiceProvider =
    Provider<PrefsService>((ref) => SharedPrefsService(ref.watch(keyValueStoreProvider)));

final Provider<PasswordService> passwordServiceProvider =
    Provider<PasswordService>((ref) => KeyValuePasswordService(ref.watch(keyValueStoreProvider)));

final Provider<FileService> fileServiceProvider =
    Provider<FileService>((ref) => AppFileService());

final Provider<ScreenshotGuard> screenshotGuardProvider =
    Provider<ScreenshotGuard>((ref) => const MethodChannelScreenshotGuard());

// ---------------------------------------------------------------------------
// Theme / locale, both persisted in SharedPreferences (Lab 5 mechanism).
// ---------------------------------------------------------------------------

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.read(prefsServiceProvider).themeMode;

  Future<void> set(ThemeMode mode) async {
    state = mode;
    await ref.read(prefsServiceProvider).setThemeMode(mode);
  }
}

final NotifierProvider<ThemeModeNotifier, ThemeMode> themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

/// `null` = follow the device language (default behaviour of MaterialApp).
class LocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() => ref.read(prefsServiceProvider).locale;

  Future<void> set(Locale? locale) async {
    state = locale;
    await ref.read(prefsServiceProvider).setLocale(locale);
  }
}

final NotifierProvider<LocaleNotifier, Locale?> localeProvider =
    NotifierProvider<LocaleNotifier, Locale?>(LocaleNotifier.new);

// ---------------------------------------------------------------------------
// Settings (students, group number, GitHub link) - the strings.xml stand-in.
// ---------------------------------------------------------------------------

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.read(prefsServiceProvider).loadSettings();

  Future<void> update(AppSettings next) async {
    state = next;
    await ref.read(prefsServiceProvider).saveSettings(next);
  }
}

final NotifierProvider<SettingsNotifier, AppSettings> settingsProvider =
    NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);

// ---------------------------------------------------------------------------
// Labs the user already opened (drives the "Done" badge on the home screen).
// ---------------------------------------------------------------------------

class VisitedLabsNotifier extends Notifier<Set<String>> {
  static const List<String> allLabIds = <String>['lab3', 'lab4', 'lab5', 'lab6'];

  @override
  Set<String> build() {
    final PrefsService prefs = ref.read(prefsServiceProvider);
    return allLabIds.where(prefs.isLabVisited).toSet();
  }

  Future<void> mark(String labId) async {
    if (state.contains(labId)) return;
    state = <String>{...state, labId};
    await ref.read(prefsServiceProvider).markLabVisited(labId);
  }
}

final NotifierProvider<VisitedLabsNotifier, Set<String>> visitedLabsProvider =
    NotifierProvider<VisitedLabsNotifier, Set<String>>(VisitedLabsNotifier.new);

// ---------------------------------------------------------------------------
// Navigation table (see app/router.dart).
// ---------------------------------------------------------------------------

final Provider<GoRouter> routerProvider = Provider<GoRouter>((ref) => buildRouter());
