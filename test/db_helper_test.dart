import 'dart:io';

import 'package:android_labs_hub/features/lab6_sqlite/data/db_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Unit tests for `DbHelper`.
///
/// Android counterpart: the `SQLiteOpenHelper` subclass of Lab 6. The tests
/// run on the FFI (desktop) implementation of SQLite, so they exercise the
/// real `onCreate` / `onUpgrade` callbacks and the CRUD helpers.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late DbHelper helper;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('lab6_test');
    helper = DbHelper(directory: tempDir.path);
  });

  tearDown(() async {
    await helper.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('schema', () {
    test('uses the required constants', () {
      expect(DbHelper.databaseName, 'peopleListDB.db');
      expect(DbHelper.tableName, 'peopleList');
      expect(DbHelper.databaseVersion, 1);
      expect(DbHelper.columnId, '_id');
      expect(DbHelper.columnName, 'name');
      expect(DbHelper.columnSurname, 'surname');
    });

    test('creates the peopleList table with the required columns', () async {
      final Database db = await helper.database;
      final List<Map<String, Object?>> info = await db.rawQuery(
        "PRAGMA table_info(${DbHelper.tableName})",
      );

      final List<String> columns =
          info.map((Map<String, Object?> row) => row['name'] as String).toList();
      // Declaration order of CREATE TABLE peopleList(...).
      expect(columns, <String>['_id', 'name', 'surname']);

      final Map<String, Object?> idRow =
          info.firstWhere((Map<String, Object?> row) => row['name'] == '_id');
      expect(idRow['type'], 'INTEGER');
      expect(idRow['pk'], 1);
      expect(idRow['notnull'], 0);
    });

    test('onUpgrade drops and recreates the table', () async {
      await helper.insertPerson(name: 'Ada', surname: 'Lovelace');
      expect(await helper.readAll(), hasLength(1));

      // Simulate a schema bump: same file, higher version -> onUpgrade.
      await helper.close();
      final DbHelper upgraded = DbHelper(directory: tempDir.path, version: 2);
      final List<Person> rows = await upgraded.readAll();

      expect(rows, isEmpty, reason: 'onUpgrade must clear the old schema');
      final Database db = await upgraded.database;
      final List<Map<String, Object?>> info = await db.rawQuery(
        "PRAGMA table_info(${DbHelper.tableName})",
      );
      expect(info, isNotEmpty, reason: 'the table must exist again');
      await upgraded.close();
    });
  });

  group('insert / read', () {
    test('inserts a row with an auto-generated id', () async {
      final int first = await helper.insertPerson(name: 'Ali', surname: 'Hassan');
      final int second = await helper.insertPerson(name: 'Sara', surname: 'Omar');

      expect(first, greaterThan(0));
      expect(second, greaterThan(first));

      final List<Person> rows = await helper.readAll();
      expect(rows, hasLength(2));
      expect(rows.first.fullName, 'Ali Hassan');
      expect(rows.last.fullName, 'Sara Omar');
    });

    test('readAll returns an empty list for a fresh database', () async {
      expect(await helper.readAll(), isEmpty);
    });

    test('persists across instances (same file)', () async {
      await helper.insertPerson(name: 'Nour', surname: 'Khaled');
      await helper.close();

      final DbHelper reopened = DbHelper(directory: tempDir.path);
      final List<Person> rows = await reopened.readAll();
      expect(rows, hasLength(1));
      expect(rows.single.fullName, 'Nour Khaled');
      await reopened.close();
    });
  });

  group('delete / clear', () {
    test('updatePerson changes only the given row', () async {
      final int keep = await helper.insertPerson(name: 'Keep', surname: 'Me');
      final int edit = await helper.insertPerson(name: 'Old', surname: 'Name');

      final int updated = await helper.updatePerson(
        id: edit,
        name: 'New',
        surname: 'Surname',
      );
      expect(updated, 1);

      final List<Person> rows = await helper.readAll();
      expect(rows, hasLength(2));
      expect(rows.first.id, keep);
      expect(rows.last.fullName, 'New Surname');
    });

    test('updating an unknown id affects no rows', () async {
      expect(
        await helper.updatePerson(id: 9999, name: 'No', surname: 'Body'),
        0,
      );
    });

    test('deletePerson removes only the given row', () async {
      final int keep = await helper.insertPerson(name: 'Keep', surname: 'Me');
      final int drop = await helper.insertPerson(name: 'Drop', surname: 'Me');

      final int deleted = await helper.deletePerson(drop);
      expect(deleted, 1);

      final List<Person> rows = await helper.readAll();
      expect(rows, hasLength(1));
      expect(rows.single.id, keep);
    });

    test('clear empties the table but keeps it usable', () async {
      await helper.insertPerson(name: 'A', surname: 'One');
      await helper.insertPerson(name: 'B', surname: 'Two');

      final int deleted = await helper.clear();
      expect(deleted, 2);
      expect(await helper.readAll(), isEmpty);

      // The table still accepts writes after Clear.
      await helper.insertPerson(name: 'C', surname: 'Three');
      expect(await helper.readAll(), hasLength(1));
    });

    test('deleting an unknown id affects no rows', () async {
      expect(await helper.deletePerson(9999), 0);
    });
  });

  test('database file name matches the assignment', () async {
    await helper.insertPerson(name: 'X', surname: 'Y');
    expect(
      File(p.join(tempDir.path, DbHelper.databaseName)).existsSync(),
      isTrue,
    );
  });
}
