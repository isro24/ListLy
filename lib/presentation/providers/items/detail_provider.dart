import 'package:flutter/material.dart';
import 'package:listly/data/models/genre_model.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';

class DetailProvider with ChangeNotifier {
  String typeName = 'Loading...';
  List<String> genreNames = [];
  bool isLoading = true;

  final int itemId;
  final ItemProvider _itemProvider;
  final TypeProvider _typeProvider;
  final GenreProvider _genreProvider;
  final ItemGenreProvider _itemGenreProvider;

  ItemModel get item => _itemProvider.items.firstWhere((i) => i.id == itemId);

  DetailProvider({
    required ItemModel item,
    required ItemProvider itemProvider,
    required TypeProvider typeProvider,
    required GenreProvider genreProvider,
    required ItemGenreProvider itemGenreProvider,
  })  : itemId = item.id!,
        _itemProvider = itemProvider,
        _typeProvider = typeProvider,
        _genreProvider = genreProvider,
        _itemGenreProvider = itemGenreProvider {
    _initialize();
    
    _itemProvider.addListener(_onDataProvidersChanged);
    _itemGenreProvider.addListener(_onDataProvidersChanged);
  }

  @override
  void dispose() {
    _itemProvider.removeListener(_onDataProvidersChanged);
    _itemGenreProvider.removeListener(_onDataProvidersChanged);
    super.dispose();
  }

  Future<void> deleteItem() async {
    await _itemProvider.deleteItem(itemId);
  }

  Future<void> _initialize() async {
    if (!_itemProvider.items.any((i) => i.id == itemId)) {
        isLoading = false;
        typeName = 'Not Found';
        notifyListeners();
        return;
    }
    await _updateData();
    isLoading = false;
    notifyListeners();
  }
  
  void _onDataProvidersChanged() {
    if (!_itemProvider.items.any((i) => i.id == itemId)) return;

    _updateData();
    notifyListeners();
  }

  Future<void> _updateData() async {
    typeName = _typeProvider.types
        .firstWhere((t) => t.id == item.typeId, orElse: () => TypeModel(name: "Unknown"))
        .name;

    final genreIds = await _itemGenreProvider.repository.getGenresByItem(itemId);
    genreNames = genreIds.map((id) {
      return _genreProvider.genres
          .firstWhere((g) => g.id == id, orElse: () => GenreModel(name: '...'))
          .name;
    }).toList();
  }
}