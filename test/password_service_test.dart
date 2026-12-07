import 'package:android_labs_hub/core/constants/app_constants.dart';
import 'package:android_labs_hub/core/services/key_value_store.dart';
import 'package:android_labs_hub/core/services/password_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// Unit tests for `PasswordService`.
///
/// Android counterpart: verifying the logic behind the original
/// `SharedPreferences`-backed password check of Labs 5 and 6.
void main() {
  late MemoryKeyValueStore store;
  late KeyValuePasswordService service;

  setUp(() {
    store = MemoryKeyValueStore();
    service = KeyValuePasswordService(store);
  });

  group('default password', () {
    test('falls back to "admin" when nothing is stored', () {
      expect(service.currentPassword, AppConstants.defaultPassword);
      expect(service.currentPassword, 'admin');
    });

    test('falls back to "admin" when the stored value is blank', () async {
      await store.setString(AppConstants.keyPassword, '   ');
      expect(service.currentPassword, 'admin');
    });
  });

  group('verify', () {
    test('accepts the default password', () {
      expect(service.verify('admin'), isTrue);
    });

    test('rejects a wrong password', () {
      expect(service.verify('wrong'), isFalse);
      expect(service.verify(''), isFalse);
    });

    test('ignores surrounding whitespace on the candidate', () {
      expect(service.verify('  admin  '), isTrue);
    });
  });

  group('setPassword', () {
    test('changes the password and is verified afterwards', () async {
      await service.setPassword('newSecret');
      expect(service.currentPassword, 'newSecret');
      expect(service.verify('newSecret'), isTrue);
      expect(service.verify('admin'), isFalse);
    });

    test('persists through a new service instance on the same store', () async {
      await service.setPassword('another');
      final KeyValuePasswordService reloaded =
          KeyValuePasswordService(store);
      expect(reloaded.currentPassword, 'another');
    });

    test('a blank value keeps the current password', () async {
      await service.setPassword('keepme');
      await service.setPassword('   ');
      expect(service.currentPassword, 'keepme');
    });
  });
}
