import 'package:listly/data/datasources/local/item_genre_dao.dart';
import 'package:listly/data/models/item_genre_model.dart';

class ItemGenreRepository {
  final ItemGenreDao dao;

  ItemGenreRepository(this.dao);

  Future<void> addItemGenres(List<ItemGenreModel> itemGenres) async {
    await dao.insertItemGenres(itemGenres);
  }

  Future<List<int>> getGenresByItem(int itemId) async {
    return await dao.getGenreIdsByItem(itemId);
  }

  Future<void> deleteGenresByItem(int itemId) async {
    await dao.deleteGenresByItem(itemId);
  }

  Future<List<Map<String, dynamic>>> getAllItemGenresWithNames() async {
    return await dao.getAllItemGenresWithNames();
  }
}
