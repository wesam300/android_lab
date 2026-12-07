import '../constants/app_constants.dart';
import 'key_value_store.dart';

/// Password storage used by Lab 5 (Passview / protected area) and Lab 6
/// (locked data-entry form).
///
/// IMPORTANT: this is intentionally abstract. The lab sheet requires
/// `SharedPreferences`, which is **not** secure storage - anyone with a
/// rooted device or a backup extraction can read it. Swapping in
/// `flutter_secure_storage` is a one-class change (see README, "Security").
abstract class PasswordService {
  /// Never blank: falls back to [AppConstants.defaultPassword] (`admin`).
  String get currentPassword;

  Future<void> setPassword(String value);

  bool verify(String candidate);
}

/// Password implementation stored in the injected [KeyValueStore].
class KeyValuePasswordService implements PasswordService {
  KeyValuePasswordService(
    this._store, {
    this.defaultPassword = AppConstants.defaultPassword,
  });

  final KeyValueStore _store;
  final String defaultPassword;

  @override
  String get currentPassword {
    final String? stored = _store.getString(AppConstants.keyPassword);
    if (stored == null || stored.trim().isEmpty) return defaultPassword;
    return stored;
  }

  @override
  Future<void> setPassword(String value) {
    final String trimmed = value.trim();
    if (trimmed.isEmpty) return Future<void>.value();
    return _store.setString(AppConstants.keyPassword, trimmed);
  }

  @override
  bool verify(String candidate) => candidate.trim() == currentPassword;
}
