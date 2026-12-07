import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:android_labs_hub/app/app.dart';

void main() {
  testWidgets('home screen shows the four lab cards', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: AndroidLabsHubApp()),
    );
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('Lab 3 · Fragments'), findsOneWidget);
    expect(find.text('Lab 4 · Intent Extras'), findsOneWidget);
    expect(find.text('Lab 5 · Files & SharedPreferences'), findsOneWidget);
    expect(find.text('Lab 6 · SQLite'), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
