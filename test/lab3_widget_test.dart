import 'package:android_labs_hub/app/app.dart';
import 'package:android_labs_hub/features/lab3_fragments/lab3_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget test for Lab 3.
///
/// Android counterpart: pressing the buttons of the sheet must run
/// `supportFragmentManager.commit { replace(...) }`, i.e. the container shows
/// exactly one fragment at a time. The extra "Toggle" button cycles through
/// all three fragments with a single tap.
void main() {
  /// Gives the test a tall window so every lab screen fits without scrolling.
  void resize(WidgetTester tester) {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  Future<void> openLab3(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    // Let the staggered home entrance finish (it is timer driven).
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lab 3 · Fragments'));
    await tester.pumpAndSettle();
    expect(find.byType(Lab3Screen), findsOneWidget);
  }

  testWidgets('First/Second buttons replace the visible fragment',
      (WidgetTester tester) async {
    resize(tester);
    await openLab3(tester);

    // Fragment 1 (student names) is shown by default.
    expect(find.text('Fragment 1'), findsOneWidget);
    expect(find.text('Fragment 2'), findsNothing);
    expect(find.text('Student A'), findsOneWidget);

    // "Second" -> Fragment 2 (group number).
    await tester.tap(find.text('Second'));
    await tester.pumpAndSettle();

    expect(find.text('Fragment 2'), findsOneWidget);
    expect(find.text('Fragment 1'), findsNothing);
    expect(find.text('Group number'), findsOneWidget);
    expect(find.text('00'), findsOneWidget);

    // "First" -> back to Fragment 1.
    await tester.tap(find.text('First'));
    await tester.pumpAndSettle();

    expect(find.text('Fragment 1'), findsOneWidget);
    expect(find.text('Fragment 2'), findsNothing);

    // "Third" -> Fragment 3 (Saint Petersburg).
    await tester.tap(find.text('Third'));
    await tester.pumpAndSettle();

    expect(find.text('Fragment 3'), findsOneWidget);
    expect(find.text('Fragment 1'), findsNothing);
    expect(find.text('Saint Petersburg'), findsOneWidget);

    // "Second" -> back to Fragment 2.
    await tester.tap(find.text('Second'));
    await tester.pumpAndSettle();

    expect(find.text('Fragment 2'), findsOneWidget);
    expect(find.text('Fragment 3'), findsNothing);
  });

  testWidgets('Toggle cycles through all three fragments in one tap',
      (WidgetTester tester) async {
    resize(tester);
    await openLab3(tester);

    expect(find.text('Fragment 1'), findsOneWidget);

    await tester.tap(find.text('Toggle'));
    await tester.pumpAndSettle();
    expect(find.text('Fragment 2'), findsOneWidget);
    expect(find.text('Fragment 1'), findsNothing);

    await tester.tap(find.text('Toggle'));
    await tester.pumpAndSettle();
    expect(find.text('Fragment 3'), findsOneWidget);
    expect(find.text('Fragment 2'), findsNothing);
    expect(find.text('Saint Petersburg'), findsOneWidget);

    await tester.tap(find.text('Toggle'));
    await tester.pumpAndSettle();
    expect(find.text('Fragment 1'), findsOneWidget);
    expect(find.text('Fragment 3'), findsNothing);
  });
}
