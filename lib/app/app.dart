import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/context_extensions.dart';
import '../l10n/generated/app_localizations.dart';
import 'providers.dart';
import 'theme.dart';

/// Root widget: theming, localization and routing.
///
/// `MaterialApp.router` is the Flutter counterpart of the single
/// `Activity` + `FragmentManager` pair that hosts every screen.
class AndroidLabsHubApp extends ConsumerWidget {
  const AndroidLabsHubApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeMode themeMode = ref.watch(themeModeProvider);
    final Locale? locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: 'Android Labs Hub',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: ref.watch(routerProvider),
      // Small helper so tests can read the l10n instance if needed.
      onGenerateTitle: (BuildContext context) => context.l10n.appTitle,
    );
  }
}
