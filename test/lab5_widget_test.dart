import 'package:android_labs_hub/app/app.dart';
import 'package:android_labs_hub/features/lab5_files_prefs/lab5_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget test for Lab 5 — the city field added to the saved profile
/// (SharedPreferences counterpart of `keyProfileCity`).
void main() {
  void resize(WidgetTester tester) {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  testWidgets('profile has a city field and saves it', (WidgetTester tester) async {
    resize(tester);

    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lab 5 · Files & SharedPreferences'));
    await tester.pumpAndSettle();
    expect(find.byType(Lab5Screen), findsOneWidget);

    // Scroll down to the profile section.
    await tester.ensureVisible(find.text('Saved profile'));
    await tester.pumpAndSettle();

    // Find the City TextField by its InputDecoration label.
    final Finder cityInput = find.byWidgetPredicate(
      (Widget widget) =>
          widget is TextField && widget.decoration?.labelText == 'City',
    );
    expect(cityInput, findsOneWidget);
    await tester.ensureVisible(cityInput);
    await tester.pumpAndSettle();
    await tester.enterText(cityInput, 'Saint Petersburg');
    await tester.pumpAndSettle();

    // The City field really received the text.
    final TextField cityField = tester.widget<TextField>(cityInput);
    expect(cityField.controller?.text, 'Saint Petersburg');

    // The saved-profile preview picks up the city after the debounce.
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(
      find.text('Name: —, Age: —, City: Saint Petersburg'),
      findsOneWidget,
    );
  });
}
