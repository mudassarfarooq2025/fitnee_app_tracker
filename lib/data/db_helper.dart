import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/activity.dart';

class DBHelper {
  DBHelper._();
  static final DBHelper instance = DBHelper._();
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final path = join(await getDatabasesPath(), 'fitness.db');
    _db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return _db!;
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE activities(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        type TEXT,
        steps INTEGER,
        durationMinutes INTEGER,
        calories REAL,
        notes TEXT
      )
    ''');
  }

  Future<int> insert(Activity a) async {
    final db = await database;
    return db.insert('activities', a.toMap());
  }

  Future<List<Activity>> getAll() async {
    final db = await database;
    final result = await db.query('activities', orderBy: 'date DESC');
    return result.map((m) => Activity.fromMap(m)).toList();
  }
}
