import 'package:listly/core/db/app_database.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:sqflite/sqlite_api.dart';

class ItemDao {
  Future<Database> get _db async => await AppDatabase.database;

  Future<int> insertItem(ItemModel item) async {
    final db = await _db;
    return await db.insert('items', item.toMap());
  }

  Future<List<ItemModel>> getAllItems() async {
    final db = await _db;
    final maps = await db.query('items', orderBy: 'id DESC');
    return maps.map((map) => ItemModel.fromMap(map)).toList();
  }

  Future<int> updateItem(ItemModel item) async {
    final db = await _db;
    return await db.update(
      'items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteItem(int id) async {
    final db = await _db;
    return await db.delete(
      'items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Map<String, dynamic>>> getAllFromTable(String tableName) async {
    final db = await _db;
    return await db.query(tableName);
  }

  Future<void> clearUserTables() async {
    final db = await _db;
    await db.delete('item_genres');
    await db.delete('items');
  }

  Future<void> batchInsert(String tableName, List<Map<String, dynamic>> data) async {
    final db = await _db;
    final batch = db.batch();
    for (final record in data) {
      batch.insert(tableName, record, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  Future<bool> existsTitleType(String title, int typeId, {int? excludeId}) async {
    final db = await _db;

    String whereClause = 'title = ? AND type_id = ?';
    List<dynamic> whereArgs = [title, typeId];

    if (excludeId != null) {
      whereClause += ' AND id != ?';
      whereArgs.add(excludeId);
    }

    final result = await db.query(
      'items',
      where: whereClause,
      whereArgs: whereArgs,
    );

    return result.isNotEmpty;
  }

  Future<void> setPinStatus(List<int> ids, bool isPinned) async {
    final db = await _db;
    final batch = db.batch();
    for (final id in ids) {
      batch.update('items', {'isPinned': isPinned ? 1 : 0}, where: 'id = ?', whereArgs: [id]);
    }
    await batch.commit(noResult: true);
  }

  Future<void> upsertItems(List<Map<String, dynamic>> data, {bool overwrite = true}) async {
  final db = await _db;
  final batch = db.batch();

  for (final record in data) {
    final conflictAlgorithm = overwrite ? ConflictAlgorithm.replace : ConflictAlgorithm.ignore;
    batch.insert('items', record, conflictAlgorithm: conflictAlgorithm);
  }
  await batch.commit(noResult: true);
}


Future<ItemModel?> getItemById(int id) async {
    final db = await _db;
    final maps = await db.query(
      'items',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return ItemModel.fromMap(maps.first);
    }
    return null;
  }
}