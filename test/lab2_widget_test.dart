import 'package:android_labs_hub/app/app.dart';
import 'package:android_labs_hub/features/lab2_login/lab2_screen.dart';
import 'package:android_labs_hub/features/lab2_login/lab2_success_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget test for Lab 2.
///
/// Android counterpart: the `Login(view)` function of `MainActivity`.
/// Correct "admin"/"admin" opens the `Second` activity; every wrong or
/// empty answer shows "Wrong data!", decrements
/// `numberOfRemainingLoginAttempts` and, after three failures, disables
/// the button with "The entrance is blocked!!!".
void main() {
  /// Tall window so the whole screen fits without scrolling.
  void resize(WidgetTester tester) {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  Future<void> openLab2(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: AndroidLabsHubApp()));
    // Let the staggered home entrance finish (it is timer driven).
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Lab 2 · Login'));
    await tester.pumpAndSettle();
    expect(find.byType(Lab2Screen), findsOneWidget);
  }

  /// Fills both fields, presses Login and lets the SnackBar live out its
  /// lifetime so no timer is left pending at the end of the test.
  Future<void> submit(WidgetTester tester, String user, String pass) async {
    await tester.enterText(find.byType(TextField).at(0), user);
    await tester.enterText(find.byType(TextField).at(1), pass);
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, 'Login'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  }

  testWidgets('correct credentials open the Second screen',
      (WidgetTester tester) async {
    resize(tester);
    await openLab2(tester);

    await submit(tester, 'admin', 'admin');

    expect(find.byType(Lab2SuccessScreen), findsOneWidget);
    // The success text is the header title and the big centred label.
    expect(find.text('You have successfully logged in!'), findsWidgets);
  });

  testWidgets('wrong credentials show Wrong data! and decrement attempts',
      (WidgetTester tester) async {
    resize(tester);
    await openLab2(tester);

    await submit(tester, 'admin', 'nope');

    // The attempts row was invisible until this first error.
    expect(find.text('Attempts left: 2'), findsOneWidget);
    expect(find.text('Wrong data!'), findsWidgets);
    expect(find.byType(Lab2SuccessScreen), findsNothing);
  });

  testWidgets('empty fields count as an error too',
      (WidgetTester tester) async {
    resize(tester);
    await openLab2(tester);

    await submit(tester, '', '');

    expect(find.text('Attempts left: 2'), findsOneWidget);
    expect(find.text('Wrong data!'), findsWidgets);
  });

  testWidgets('three failures block the entrance and disable Login',
      (WidgetTester tester) async {
    resize(tester);
    await openLab2(tester);

    await submit(tester, 'x', 'y');
    await submit(tester, 'x', 'y');
    await submit(tester, 'x', 'y');

    expect(find.text('Attempts left: 0'), findsOneWidget);
    expect(find.text('The entrance is blocked!!!'), findsOneWidget);

    // login.isEnabled = false in the Kotlin code.
    final FilledButton button =
        tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Login'));
    expect(button.onPressed, isNull);

    // edit_user / edit_password are locked as well.
    for (final TextField field in tester.widgetList<TextField>(
      find.byType(TextField),
    )) {
      expect(field.enabled, isFalse);
    }

    // A locked screen can no longer reach the Second activity.
    expect(find.byType(Lab2SuccessScreen), findsNothing);
  });
}
