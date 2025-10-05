import 'package:listly/core/db/app_database.dart';
import 'package:listly/data/models/type_model.dart';

class TypeDao {
  Future<List<TypeModel>> getAllTypes() async {
    final db = await AppDatabase.database;
    final result = await db.query('types', orderBy: 'name ASC');
    return result.map((map) => TypeModel.fromMap(map)).toList();
  }

  Future<int> insertType(TypeModel type) async {
    final db = await AppDatabase.database;
    return await db.insert('types', type.toMap());
  }

  Future<int> updateType(TypeModel type) async {
    final db = await AppDatabase.database;
    return await db.update(
      'types',
      type.toMap(),
      where: 'id = ?',
      whereArgs: [type.id],
    );
  }

  Future<int> deleteType(int id) async {
    final db = await AppDatabase.database;
    return await db.delete('types', where: 'id = ?', whereArgs: [id]);
  }
}
