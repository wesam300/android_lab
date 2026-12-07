import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'core/services/key_value_store.dart';

/// Application entry point.
///
/// Android counterpart: `Activity.onCreate()` - everything that must exist
/// before the first frame (SharedPreferences, plugins) is initialized here.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // SharedPreferences is the storage required by the lab sheet.
  final SharedPreferencesStore store = await SharedPreferencesStore.open();

  runApp(
    ProviderScope(
      overrides: <Override>[
        keyValueStoreProvider.overrideWithValue(store),
      ],
      child: const AndroidLabsHubApp(),
    ),
  );
}
