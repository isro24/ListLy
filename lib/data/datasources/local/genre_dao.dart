import 'package:listly/core/db/app_database.dart';
import 'package:listly/data/models/genre_model.dart';
import 'package:sqflite/sqflite.dart';

class GenreDao {
  Future<Database> get _db async => await AppDatabase.database;

  Future<int> insertGenre(GenreModel genre) async {
    final db = await _db;
    return await db.insert('genres', genre.toMap());
  }

  Future<List<GenreModel>> getAllGenres() async {
    final db = await _db;
    final result = await db.query('genres', orderBy: 'name ASC');
    return result.map((map) => GenreModel.fromMap(map)).toList();
  }

  Future<int> updateGenre(GenreModel genre) async {
    final db = await _db;
    return await db.update(
      'genres',
      genre.toMap(),
      where: 'id = ?',
      whereArgs: [genre.id],
    );
  }

  Future<int> deleteGenre(int id) async {
    final db = await _db;
    return await db.delete(
      'genres',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
