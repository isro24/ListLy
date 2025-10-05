import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'listly.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE types(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE genres(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE items(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            type_id INTEGER NOT NULL,
            description TEXT,
            progressType TEXT NOT NULL,
            lastProgress INTEGER NOT NULL,
            statusUser TEXT NOT NULL,
            statusOriginal TEXT,
            rating REAL,
            note TEXT,
            image TEXT,
            bannerImage TEXT,
            releasedDay TEXT,
            createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            sourceId TEXT,
            source TEXT,
            isSynced INTEGER DEFAULT 0,
            isPinned INTEGER NOT NULL DEFAULT 0,
            FOREIGN KEY (type_id) REFERENCES types(id) 
          )
        ''');

        await db.execute('''
          CREATE TABLE item_genres(
            item_id INTEGER,
            genre_id INTEGER,
            PRIMARY KEY (item_id, genre_id),
            FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE CASCADE,
            FOREIGN KEY (genre_id) REFERENCES genres(id) ON DELETE CASCADE
          )
        ''');

        final defaultTypes = ["Manhwa", "Manga", "Anime", "Manhua", "Manhwa 18+", "Film", "K-Drama", "J-Drama", "Manga 18+", "Donghua"];
        for (var t in defaultTypes) {
          await db.insert('types', {'name': t});
        }

        final defaultGenres = [
          "Action", "Adventure", "Comedy", "Drama", "Fantasy",
          "Romance", "Sci-Fi", "Slice of Life", "Thriller",
          "Horror", "Sports", "Mystery",
          "Supernatural", "Mecha", "Historical", "Crime",
          "Psychological", "Music", "Magical Girl", "Ecchi",
          "Martial Arts", "Shoujo", "Shounen", "Seinen", "Josei"
        ];
        for (var g in defaultGenres) {
          await db.insert('genres', {'name': g});
        }
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.insert('types', {'name': 'Anime 18+'});
          await db.insert('genres', {'name': 'Isekai'});
          await db.insert('genres', {'name': 'School'});
        }
      },
    );
  }
}
