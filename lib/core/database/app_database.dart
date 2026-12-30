import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static Database? _database;

  static Future<Database> get instance async {
    return _database ??= await _open();
  }

  static Future<Database> _open() async {
    final databasePath = await getDatabasesPath();
    return openDatabase(
      path.join(databasePath, 'zad_almuslim.db'),
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE reading_progress (
            surah_number INTEGER PRIMARY KEY,
            ayah_number INTEGER NOT NULL,
            updated_at INTEGER NOT NULL
          )
        ''');
        await database.execute('''
          CREATE TABLE bookmarks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            surah_number INTEGER NOT NULL,
            ayah_number INTEGER NOT NULL,
            note TEXT,
            created_at INTEGER NOT NULL
          )
        ''');
        await database.execute('''
          CREATE TABLE tasbeeh_counters (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            target INTEGER NOT NULL,
            count INTEGER NOT NULL,
            updated_at INTEGER NOT NULL
          )
        ''');
        await database.execute('''
          CREATE TABLE dhikr_progress (
            dhikr_id TEXT PRIMARY KEY,
            completed INTEGER NOT NULL,
            target INTEGER NOT NULL,
            progress_date TEXT NOT NULL
          )
        ''');
      },
    );
  }
}
