import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  // Instance tunggal resmi (Singleton) agar bisa dipanggil menggunakan '.instance'
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('pacetune_local.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE workout_sessions (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        date_time TEXT NOT NULL,
        duration_seconds INTEGER NOT NULL,
        distance_km REAL NOT NULL,
        avg_pace TEXT NOT NULL,
        avg_heart_rate INTEGER NOT NULL,
        max_heart_rate INTEGER NOT NULL,
        zone_2_percentage REAL NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE played_tracks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        session_id TEXT NOT NULL,
        track_title TEXT NOT NULL,
        artist_name TEXT NOT NULL,
        track_bpm INTEGER NOT NULL,
        user_bpm_at_track INTEGER NOT NULL,
        FOREIGN KEY (session_id) REFERENCES workout_sessions (id) ON DELETE CASCADE
      )
    ''');
  }

  // Fungsi batch insert data
  Future<void> insertWorkoutSession(Map<String, dynamic> sessionData, List<Map<String, dynamic>> tracksData) async {
    final db = await instance.database;

    await db.transaction((txn) async {
      await txn.insert('workout_sessions', sessionData, conflictAlgorithm: ConflictAlgorithm.replace);
      for (var track in tracksData) {
        await txn.insert('played_tracks', track, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  Future<List<Map<String, dynamic>>> fetchAllSessions() async {
    final db = await instance.database;
    return await db.query('workout_sessions', orderBy: 'date_time DESC');
  }

  Future close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}
