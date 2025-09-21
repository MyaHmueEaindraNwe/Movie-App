import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';


class WatchlistDatabase {
  static final WatchlistDatabase instance = WatchlistDatabase._init();
  static Database? _database;

  WatchlistDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final directory = await getApplicationDocumentsDirectory(); 
    final path = join(directory.path, 'watchlist.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE watchlist (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        image TEXT,
        rating REAL,
        genre TEXT,
        year INTEGER
      )
    ''');
  }

  Future<int> addMovie(Map<String, dynamic> movie) async {
    final db = await instance.database;
    return await db.insert('watchlist', movie);
  }

  Future<List<Map<String, dynamic>>> fetchMovies() async {
    final db = await instance.database;
    return await db.query('watchlist');
  }

  Future<int> removeMovie(int id) async {
    final db = await instance.database;
    return await db.delete('watchlist', where: 'id = ?', whereArgs: [id]);
  }
}