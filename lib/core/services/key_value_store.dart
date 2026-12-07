import 'package:shared_preferences/shared_preferences.dart';

/// Minimal key/value abstraction.
///
/// Android counterpart: `SharedPreferences` (an XML file kept in the app's
/// private storage). Everything in the app reads and writes through this
/// interface so the backing store can be swapped for
/// `flutter_secure_storage` without touching feature code (see README).
abstract class KeyValueStore {
  String? getString(String key);
  bool? getBool(String key);
  int? getInt(String key);

  Future<bool> setString(String key, String value);
  Future<bool> setBool(String key, bool value);
  Future<bool> setInt(String key, int value);
  Future<bool> remove(String key);
}

/// Production implementation backed by the `shared_preferences` package.
class SharedPreferencesStore implements KeyValueStore {
  SharedPreferencesStore._(this._prefs);

  final SharedPreferences _prefs;

  /// Must be awaited before `runApp`.
  static Future<SharedPreferencesStore> open() async =>
      SharedPreferencesStore._(await SharedPreferences.getInstance());

  @override
  String? getString(String key) => _prefs.getString(key);

  @override
  bool? getBool(String key) => _prefs.getBool(key);

  @override
  int? getInt(String key) => _prefs.getInt(key);

  @override
  Future<bool> setString(String key, String value) => _prefs.setString(key, value);

  @override
  Future<bool> setBool(String key, bool value) => _prefs.setBool(key, value);

  @override
  Future<bool> setInt(String key, int value) => _prefs.setInt(key, value);

  @override
  Future<bool> remove(String key) => _prefs.remove(key);
}

/// In-memory implementation used by unit/widget tests.
class MemoryKeyValueStore implements KeyValueStore {
  final Map<String, Object> _data = <String, Object>{};

  @override
  String? getString(String key) => _data[key] as String?;

  @override
  bool? getBool(String key) => _data[key] as bool?;

  @override
  int? getInt(String key) => _data[key] as int?;

  @override
  Future<bool> setString(String key, String value) async {
    _data[key] = value;
    return true;
  }

  @override
  Future<bool> setBool(String key, bool value) async {
    _data[key] = value;
    return true;
  }

  @override
  Future<bool> setInt(String key, int value) async {
    _data[key] = value;
    return true;
  }

  @override
  Future<bool> remove(String key) async => _data.remove(key) != null;
}
