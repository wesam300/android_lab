import 'package:android_labs_hub/app/app.dart';
import 'package:android_labs_hub/features/lab4_intent/lab4_screen1.dart';
import 'package:android_labs_hub/features/lab4_intent/lab4_screen2.dart';
import 'package:android_labs_hub/features/lab4_intent/lab4_screen3.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget test for Lab 4.
///
/// Android counterpart: Screen 1 fills two fields and starts Screen 2 with
/// `intent.putExtra(...)`; Screen 2 shows both extras and sends a value back
/// with `setResult` + `finish()`, which Screen 1 reads in `onActivityResult`.
void main() {
  /// Tall window so both screens fit without scrolling.
  void resize(WidgetTester tester) {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  /// Scopes a finder to one of the two screens: both routes stay in the
  /// widget tree at the same time, so unscoped finders would match twice.
  Finder onScreen1(Finder matching) => find.descendant(
        of: find.byType(Lab4Screen1),
        matching: matching,
        skipOffstage: false,
      );

  Finder onScreen2(Finder matching) => find.descendant(
        of: find.byType(Lab4Screen2),
        matching: matching,
        skipOffstage: false,
      );

  Finder onScreen3(Finder matching) => find.descendant(
        of: find.byType(Lab4Screen3),
        matching: matching,
        skipOffstage: false,
      );

  testWidgets('Screen 1 sends both extras and receives a value back',
      (WidgetTester tester) async {
    resize(tester);

    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lab 4 · Intent Extras'));
    await tester.pumpAndSettle();
    expect(find.byType(Lab4Screen1), findsOneWidget);

    // Fill the two "Intent extra" fields (the second one is mandatory).
    final Finder fields =
        onScreen1(find.byType(TextField));
    expect(fields, findsNWidgets(3));
    await tester.enterText(fields.at(0), 'Hello from Screen 1');
    await tester.enterText(fields.at(1), 'Second extra value');
    await tester.pump();

    await tester.tap(onScreen1(find.widgetWithText(FilledButton, 'Send')));
    await tester.pumpAndSettle();

    // Screen 2 must show both extras.
    expect(find.byType(Lab4Screen2), findsOneWidget);
    expect(onScreen2(find.text('Hello from Screen 1')), findsOneWidget);
    expect(onScreen2(find.text('Second extra value')), findsOneWidget);
    expect(onScreen2(find.text('Intent extra #1')), findsOneWidget);
    expect(onScreen2(find.text('Intent extra #2')), findsOneWidget);

    // Screen 2 sends a value back (Navigator.pop(result)).
    final Finder reply = onScreen2(find.byType(TextField));
    expect(reply, findsOneWidget);
    await tester.enterText(reply, 'Result from Screen 2');
    await tester.pump();

    await tester.tap(
        onScreen2(find.widgetWithText(FilledButton, 'Send back')));
    await tester.pumpAndSettle();

    // Back on Screen 1: the returned value is displayed.
    expect(find.byType(Lab4Screen2), findsNothing);
    expect(onScreen1(find.text('Result from Screen 2')), findsOneWidget);
  });

  testWidgets('mandatory extra field blocks navigation with a message',
      (WidgetTester tester) async {
    resize(tester);

    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lab 4 · Intent Extras'));
    await tester.pumpAndSettle();

    // Empty inputs -> no navigation, a SnackBar explains why.
    await tester.tap(onScreen1(find.widgetWithText(FilledButton, 'Send')));
    await tester.pump();

    expect(find.byType(Lab4Screen2), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);

    // Let the SnackBar auto-dismiss so no timer is left pending.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('city extra is sent to Screen 3 and shown there',
      (WidgetTester tester) async {
    resize(tester);

    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lab 4 · Intent Extras'));
    await tester.pumpAndSettle();
    expect(find.byType(Lab4Screen1), findsOneWidget);

    // Fill the two mandatory fields plus the city field.
    final Finder fields = onScreen1(find.byType(TextField));
    expect(fields, findsNWidgets(3));
    await tester.enterText(fields.at(0), 'Hello from Screen 1');
    await tester.enterText(fields.at(1), 'Second extra value');
    await tester.enterText(fields.at(2), 'Saint Petersburg');
    await tester.pump();

    // Choose Screen 3 as the destination.
    await tester.tap(onScreen1(find.widgetWithText(ChoiceChip, 'Screen 3')));
    await tester.pumpAndSettle();

    await tester.tap(
        onScreen1(find.widgetWithText(FilledButton, 'Send to Screen 3')));
    await tester.pumpAndSettle();

    // Screen 3 must show all three extras, including the city.
    expect(find.byType(Lab4Screen3), findsOneWidget);
    expect(onScreen3(find.text('Hello from Screen 1')), findsOneWidget);
    expect(onScreen3(find.text('Second extra value')), findsOneWidget);
    expect(onScreen3(find.text('Saint Petersburg')), findsNWidgets(2));

    // Send a value back and return to Screen 1.
    final Finder reply = onScreen3(find.byType(TextField));
    await tester.enterText(reply, 'Result from Screen 3');
    await tester.pump();
    await tester.tap(
        onScreen3(find.widgetWithText(FilledButton, 'Send back')));
    await tester.pumpAndSettle();

    expect(find.byType(Lab4Screen3), findsNothing);
    expect(onScreen1(find.text('Result from Screen 3')), findsOneWidget);
  });

  testWidgets('city is required when sending to Screen 3',
      (WidgetTester tester) async {
    resize(tester);

    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lab 4 · Intent Extras'));
    await tester.pumpAndSettle();

    // Select Screen 3 but leave the city empty.
    await tester.tap(onScreen1(find.widgetWithText(ChoiceChip, 'Screen 3')));
    await tester.pumpAndSettle();

    final Finder fields = onScreen1(find.byType(TextField));
    await tester.enterText(fields.at(0), 'Hello from Screen 1');
    await tester.enterText(fields.at(1), 'Second extra value');
    await tester.pump();

    await tester.tap(
        onScreen1(find.widgetWithText(FilledButton, 'Send to Screen 3')));
    await tester.pump();

    expect(find.byType(Lab4Screen3), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}
