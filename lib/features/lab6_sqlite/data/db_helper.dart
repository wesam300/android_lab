import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// One row of the `peopleList` table.
class Person {
  const Person({required this.id, required this.name, required this.surname});

  final int id;
  final String name;
  final String surname;

  String get fullName => '$name $surname';

  factory Person.fromRow(Map<String, Object?> row) => Person(
        id: (row[DbHelper.columnId] as num?)?.toInt() ?? 0,
        name: (row[DbHelper.columnName] as String?) ?? '',
        surname: (row[DbHelper.columnSurname] as String?) ?? '',
      );
}

/// Android counterpart of the `DbHelper` class of Lab 6, i.e. a subclass of
/// `SQLiteOpenHelper`.
///
/// * `onCreate`  -> creates `peopleList` on the first run
/// * `onUpgrade` -> drops and recreates it (schema version bump)
/// * constants   -> table/column names, so a typo cannot break the schema
class DbHelper {
  DbHelper({String? directory, String? name, int? version})
      : _directory = directory,
        _databaseName = name ?? databaseName,
        _version = version ?? databaseVersion;

  // --- schema constants (static final/const in the Kotlin version) --------
  static const String databaseName = 'peopleListDB.db';
  static const String tableName = 'peopleList';
  static const int databaseVersion = 1;

  static const String columnId = '_id';
  static const String columnName = 'name';
  static const String columnSurname = 'surname';

  static const String createTableSql =
      'CREATE TABLE $tableName('
      '$columnId INTEGER PRIMARY KEY AUTOINCREMENT, '
      '$columnName TEXT, '
      '$columnSurname TEXT)';

  static const String dropTableSql = 'DROP TABLE IF EXISTS $tableName';

  final String? _directory;
  final String _databaseName;

  /// Normally [databaseVersion]; overridable so tests can simulate a schema
  /// upgrade and exercise `onUpgrade`.
  final int _version;

  Future<Database>? _database;

  /// Opens (and caches) the database handle.
  Future<Database> get database => _database ??= _open();

  Future<Database> _open() async {
    final String baseDirectory = _directory ?? await getDatabasesPath();
    final String path = p.join(baseDirectory, _databaseName);
    return openDatabase(
      path,
      version: _version,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  /// CREATE TABLE - called the first time the database is opened.
  Future<void> _onCreate(Database db, int version) async {
    await db.execute(createTableSql);
  }

  /// Called when `databaseVersion` is greater than the stored version.
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    await db.execute(dropTableSql);
    await _onCreate(db, newVersion);
  }

  // --- CRUD ---------------------------------------------------------------

  /// Write: insert a row and return its generated id.
  Future<int> insertPerson({required String name, required String surname}) async {
    final Database db = await database;
    return db.insert(
      tableName,
      <String, Object>{columnName: name, columnSurname: surname},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Read: every row ordered by id.
  Future<List<Person>> readAll() async {
    final Database db = await database;
    final List<Map<String, Object?>> rows =
        await db.query(tableName, orderBy: '$columnId ASC');
    return rows.map(Person.fromRow).toList(growable: false);
  }

  /// Update: change the name/surname of an existing row.
  Future<int> updatePerson({
    required int id,
    required String name,
    required String surname,
  }) async {
    final Database db = await database;
    return db.update(
      tableName,
      <String, Object>{columnName: name, columnSurname: surname},
      where: '$columnId = ?',
      whereArgs: <Object>[id],
    );
  }

  /// Delete a single record (swipe-to-delete in the UI).
  Future<int> deletePerson(int id) async {
    final Database db = await database;
    return db.delete(tableName, where: '$columnId = ?', whereArgs: <Object>[id]);
  }

  /// Clear: delete every row but keep the table.
  Future<int> clear() async {
    final Database db = await database;
    return db.delete(tableName);
  }

  Future<void> close() async {
    final Future<Database>? pending = _database;
    _database = null;
    final Database? db = await pending;
    await db?.close();
  }
}
