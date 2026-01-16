import 'package:flutter_app_1/data/model/task.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart';

class TaskDb {
  static final TaskDb _instance = TaskDb._internal();
  TaskDb._internal();

  factory TaskDb() {
    return _instance;
  }

  Future<void> _createTables(Database db) async {
    await db.execute("""
       CREATE TABLE ${Task.TABLE_NAME} (
       id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
       title TEXT NOT NULL,
       desc TEXT NOT NULL,
       status INTEGER NOT NULL,
       createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
     )
    """);
  }

  Future<Database> _openDb() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbPath = join(dir.path, "todo_database.db");
    return openDatabase(
      dbPath,
      // We need to change the version number here everytime
      // database is updated.
      version: 2,
      onCreate: (db, version) => _createTables(db),
      onUpgrade: (db, oldVersion, newVersion) async {
        print("updating: $oldVersion, $newVersion");
        _upgrade(db, oldVersion, newVersion);
      },
    );
  }

  // The reason we need to upgrade database is to for example add new fields to
  // a database that already has existing data.
  //
  // TODO: fix this, version not upgrading, keeps throwing column not in database
  Future<void> _upgrade(Database db, int oldVersion, int newVersion) async {
    print("old-version: $oldVersion, version-new: $newVersion");
    if (oldVersion < 2) {
      await db.execute("""
         ALTER TABLE ${Task.TABLE_NAME} ADD COLUMN priority INTEGER NOT NULL DEFAULT 0
        """);
    }
  }

  Future<List<Map<String, dynamic>>> getAllTasks() async {
    final db = await _openDb();
    return db.query(Task.TABLE_NAME, orderBy: "id");
  }

  // return of int represents the row id of the inserted record, returned by insert
  //
  // db.insert performs an I/O operation (database write)
  //
  // we don't necessarily need the return type of the id, but it makes debugging easier,
  // and future requirements might need it
  Future<int> createTask(Task task) async {
    final db = await _openDb();
    return db.insert(
      Task.TABLE_NAME,
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getTaskById(String id) async {
    final db = await _openDb();
    return db.query(Task.TABLE_NAME, where: "id = ?", whereArgs: [id]);
  }

  Future<int> updateTask(Task task) async {
    final db = await _openDb();
    return db.update(
      Task.TABLE_NAME,
      task.toMap(),
      where: "id = ?",
      whereArgs: [task.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _openDb();
    return db.delete(Task.TABLE_NAME, where: "id = ?", whereArgs: [id]);
  }
}
