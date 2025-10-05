import 'package:listly/core/db/app_database.dart';
import 'package:listly/data/models/item_genre_model.dart';
import 'package:sqflite/sqflite.dart';

class ItemGenreDao {
  Future<Database> get _db async => await AppDatabase.database;

  Future<void> insertItemGenres(List<ItemGenreModel> itemGenres) async {
    final db = await _db;
    for (var itemGenre in itemGenres) {
      await db.insert('item_genres', itemGenre.toMap());
    }
  }

  Future<List<int>> getGenreIdsByItem(int itemId) async {
    final db = await _db;
    final result = await db.query(
      'item_genres',
      where: 'item_id = ?',
      whereArgs: [itemId],
    );
    return result.map((row) => row['genre_id'] as int).toList();
  }

  Future<List<Map<String, dynamic>>> getAllItemGenresWithNames() async {
    final db = await _db;
    return await db.rawQuery('''
      SELECT item_genres.item_id, item_genres.genre_id, genres.name AS genre_name
      FROM item_genres
      INNER JOIN genres ON item_genres.genre_id = genres.id
    ''');
  }

  Future<void> deleteGenresByItem(int itemId) async {
    final db = await _db;
    await db.delete('item_genres', where: 'item_id = ?', whereArgs: [itemId]);
  }
}
