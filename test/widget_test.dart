import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:android_labs_hub/app/app.dart';

void main() {
  testWidgets('home screen shows the five lab cards', (WidgetTester tester) async {
    // Tall window: five cards in two columns need more than the default
    // 800x600 test surface to all fit inside the ListView.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const ProviderScope(child: AndroidLabsHubApp()),
    );
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('Lab 2 · Login'), findsOneWidget);
    expect(find.text('Lab 3 · Fragments'), findsOneWidget);
    expect(find.text('Lab 4 · Intent Extras'), findsOneWidget);
    expect(find.text('Lab 5 · Files & SharedPreferences'), findsOneWidget);
    expect(find.text('Lab 6 · SQLite'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
