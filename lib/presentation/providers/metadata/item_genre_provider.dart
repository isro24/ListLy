import 'package:flutter/foundation.dart';
import 'package:listly/data/models/item_genre_model.dart';
import 'package:listly/data/repository/item_genre_repository.dart';

class ItemGenreProvider with ChangeNotifier {
  final ItemGenreRepository repository;

  List<int> _selectedGenreIds = [];

  List<int> get selectedGenreIds => _selectedGenreIds;

  final Map<int, List<int>> _itemGenres = {};
  Map<int, List<int>> get itemGenres => _itemGenres;

  ItemGenreProvider(this.repository);

  Future<void> loadAllItemGenres() async {
    final all = await repository.getAllItemGenresWithNames();
    _itemGenres.clear();
    for (var row in all) {
      final itemId = row['item_id'] as int;
      final genreId = row['genre_id'] as int;
      _itemGenres.putIfAbsent(itemId, () => []).add(genreId);
    }
    notifyListeners();
    
  }

 Future<void> saveItemGenres(int itemId, List<int> genreIds) async {
    await repository.deleteGenresByItem(itemId);

    final itemGenres = genreIds
        .map((genreId) => ItemGenreModel(itemId: itemId, genreId: genreId))
        .toList();

    if (itemGenres.isNotEmpty) {
      await repository.addItemGenres(itemGenres);
    }
    _itemGenres[itemId] = genreIds;
      _selectedGenreIds = genreIds;
      notifyListeners();
  }

  Future<void> updateItemGenres(int itemId, List<int> genreIds) async {
    await repository.deleteGenresByItem(itemId);
    await saveItemGenres(itemId, genreIds);
  }
}
