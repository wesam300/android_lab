import 'package:android_labs_hub/app/app.dart';
import 'package:android_labs_hub/app/providers.dart';
import 'package:android_labs_hub/core/constants/app_constants.dart';
import 'package:android_labs_hub/features/lab4_intent/lab4_arguments.dart';
import 'package:android_labs_hub/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Regression test for horizontal overflows.
///
/// A 320 px wide window with the long Russian labels is the worst realistic
/// case. The default test font is wider than any real font, so a layout that
/// passes here is safe on a phone.
void main() {
  setUpAll(() {
    // Lab 6 opens a real SQLite database; the FFI factory replaces the
    // Android plugin that does not exist in the test VM.
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  void useNarrowWindow(WidgetTester tester, Locale locale) {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.localesTestValue = <Locale>[locale];
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  }

  Future<ProviderContainer> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    // The home screen uses a timer-driven staggered entrance.
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(tester.element(find.byType(MaterialApp)));
  }

  /// Scrolls the button into view first: the screens are scrollable and a
  /// 640 px tall window cannot show everything at once.
  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  /// Lab 6 talks to a real database, and its loading spinner animates forever
  /// from `pumpAndSettle`'s point of view. This gives the isolate real time
  /// to answer while frames keep being produced.
  Future<void> settleIo(WidgetTester tester) async {
    for (int i = 0; i < 30; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> check(WidgetTester tester, ProviderContainer container,
      String route, Object? extra) async {
    container.read(routerProvider).push(route, extra: extra);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'overflow at $route');
  }

  for (final Locale locale in <Locale>[const Locale('en'), const Locale('ru')]) {
    testWidgets('no overflow on any screen (${locale.languageCode})',
        (WidgetTester tester) async {
      useNarrowWindow(tester, locale);
      final AppLocalizations l10n = lookupAppLocalizations(locale);
      final ProviderContainer container = await pumpApp(tester);

      await check(tester, container, Routes.settings, null);

      // Lab 2: the login form, its self-test and the success screen.
      await check(tester, container, Routes.lab2, null);

      // Three failed attempts render the error, the counter and finally
      // the blocked state at 320 px with the long Russian labels.
      final Finder loginButton =
          find.widgetWithText(FilledButton, l10n.lab2Login);
      for (int i = 0; i < 3; i++) {
        await tapVisible(tester, loginButton);
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull, reason: 'overflow in Lab 2');

      await check(tester, container, Routes.lab2Study, null);
      await check(tester, container, Routes.lab2Success, null);

      await check(tester, container, Routes.lab3, null);
      await tapVisible(tester, find.text(l10n.lab3Second));
      await tapVisible(tester, find.text(l10n.lab3Toggle));
      expect(tester.takeException(), isNull);

      await check(tester, container, Routes.lab3Study, null);

      await check(tester, container, Routes.lab4, null);
      await check(
        tester,
        container,
        Routes.lab4Screen2,
        const Lab4Arguments(
          firstText: 'Первый текст из Screen 1',
          secondText: 'Второй обязательный текст',
        ),
      );
      await check(
        tester,
        container,
        Routes.lab4Screen3,
        const Lab4Arguments(
          firstText: 'Первый текст из Screen 1',
          secondText: 'Второй обязательный текст',
          city: 'Санкт-Петербург',
        ),
      );
      await check(tester, container, Routes.lab4Study, null);

      await check(tester, container, Routes.lab5, null);
      await check(tester, container, Routes.lab5Study, null);

      await check(tester, container, Routes.lab6, null);

      // Unlock Lab 6 to render the form, the list and the extra section.
      await tester.enterText(find.byType(TextField).first, 'admin');
      await tester.ensureVisible(find.text(l10n.unlock));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.unlock));
      await tester.pump();
      await settleIo(tester);
      expect(tester.takeException(), isNull, reason: 'overflow in Lab 6');

      // Insert, then edit: both paths render list tiles and dialogs.
      await tester.enterText(find.byType(TextField).at(0), 'Иван');
      await tester.enterText(find.byType(TextField).at(1), 'Петров');
      await tester.ensureVisible(
        find.widgetWithText(FilledButton, l10n.lab6Write),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, l10n.lab6Write));
      await tester.pump();
      await settleIo(tester);
      await tester.pump(const Duration(seconds: 5));
      expect(tester.takeException(), isNull, reason: 'overflow after insert');

      await tester.ensureVisible(
        find.byTooltip(l10n.lab6EditRecord).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(l10n.lab6EditRecord).first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'overflow in edit dialog');
      await tester.enterText(find.byType(TextField).last, 'Сидоров');
      await tester.tap(find.widgetWithText(FilledButton, l10n.lab6Update));
      await tester.pump();
      await settleIo(tester);
      await tester.pump(const Duration(seconds: 5));
      expect(tester.takeException(), isNull, reason: 'overflow after update');
      expect(
        find.textContaining('Сидоров'),
        findsWidgets,
        reason: 'the edit must reach the list',
      );

      await check(tester, container, Routes.lab6Study, null);
    });
  }
}
