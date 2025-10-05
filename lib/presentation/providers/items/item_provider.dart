import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/data/repository/item_repository.dart';
import 'package:listly/presentation/pages/settings/dialog/restore_strategy_dialog.dart';
import 'package:listly/presentation/providers/metadata/genre_provider.dart';
import 'package:listly/presentation/providers/metadata/item_genre_provider.dart';
import 'package:listly/presentation/providers/metadata/type_provider.dart';
import 'package:listly/services/export_services.dart';

enum RestoreStrategy {
  wipeAndReplace,
  mergeOverwrite,
  mergeSkip,
}

class ItemProvider with ChangeNotifier {
  final ItemRepository repository;
  List<ItemModel> _items = [];

  List<ItemModel> get items => _items;

  ItemProvider(this.repository);

  // CRUD Operations
  Future<void> loadItems() async {
    _items = await repository.getAllItems();
    notifyListeners();
  }

  Future<int> addItem(ItemModel item, {File? imageFile, File? bannerImageFile}) async {
    final now = DateTime.now();
    final itemToSave = item.copyWith(createdAt: now, updatedAt: now);
    final id = await repository.insertItem(itemToSave, imageFile: imageFile, bannerImageFile: bannerImageFile);
    
    final newItemFromDb = await repository.dao.getItemById(id);
    if (newItemFromDb != null) {
      _items.insert(0, newItemFromDb);
      notifyListeners();
    }
    return id;
  }

  Future<void> updateItem(ItemModel item, {File? imageFile, File? bannerImageFile}) async {
    await repository.updateItem(item, imageFile: imageFile, bannerImageFile: bannerImageFile);
    final index = _items.indexWhere((i) => i.id == item.id);
    if (index != -1) {
      final updatedItemFromDb = await repository.dao.getItemById(item.id!);
      if (updatedItemFromDb != null) {
        _items[index] = updatedItemFromDb;
        notifyListeners();
      }
    }
  }

  Future<void> deleteItem(int id) async {
    await repository.deleteItem(id);
    _items.removeWhere((i) => i.id == id);
    notifyListeners();
  }

  Future<void> deleteMultipleItems(List<int> ids) async {
    _items.removeWhere((i) => ids.contains(i.id));
    await Future.wait(ids.map((id) => repository.deleteItem(id)));
    notifyListeners();
  }

  Future<void> deleteAllData() async {
    await repository.deleteAllUserData();
    _items = [];
    notifyListeners();
  }
  
  // Pinning Logic
  Future<void> setPinStatusForItems(Set<int> itemIds, bool isPinned) async {
    if (itemIds.isEmpty) return;
    await repository.setPinStatus(itemIds.toList(), isPinned);
    await loadItems();
  }

  // Backup & Restore
  Future<String?> backupData() async {
    try {
      final backupData = await repository.getFullBackupData();
      return await ExportService.exportToJson(backupData); 
    } catch (e, s) {
      debugPrint('Backup data error: $e\n$s');
      return null;
    }
  }

  Future<bool> restoreData(BuildContext context) async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['json']);
      if (result == null || result.files.single.path == null) return false;

      final RestoreStrategy? strategy = await showDialog<RestoreStrategy>(
        context: context,
        builder: (_) => const RestoreStrategyDialog(),
      );
      if (strategy == null) return false;

      final file = File(result.files.single.path!);
      final data = jsonDecode(await file.readAsString());
      if (data is! Map<String, dynamic>) return false;

      await repository.restoreData(data, strategy);
      await loadItems(); 
      return true;
    } catch (e, s) {
      debugPrint('Restore error: $e\n$s');
      return false;
    }
  }

  // PDF Export
  Future<bool> exportDataPdf({
    required GenreProvider genreProvider,
    required ItemGenreProvider itemGenreProvider,
    required TypeProvider typeProvider,
  }) async {
    try {
      final itemsWithNames = await _getItemsWithNames(
        genreProvider: genreProvider,
        itemGenreProvider: itemGenreProvider,
        typeProvider: typeProvider,
      );
      return await ExportService.exportToPdf(itemsWithNames); 
    } catch (e, s) {
      debugPrint('PDF export preparation error: $e\n$s');
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> _getItemsWithNames({
    required GenreProvider genreProvider,
    required ItemGenreProvider itemGenreProvider,
    required TypeProvider typeProvider,
  }) async {
    final itemsToProcess = List<ItemModel>.from(_items);

    final typeNames = {for (var t in typeProvider.types) t.id!: t.name};
    final genreNames = {for (var g in genreProvider.genres) g.id!: g.name};

    final result = <Map<String, dynamic>>[];
    for (var item in itemsToProcess) {
      final genreIds = itemGenreProvider.itemGenres[item.id] ?? [];
      final genres = genreIds.map((id) => genreNames[id] ?? '').where((s) => s.isNotEmpty).join(', ');

      result.add({
        'title': item.title,
        'statusOriginal': item.statusOriginal,
        'type': typeNames[item.typeId] ?? '',
        'genres': genres,
        'description': item.description ?? '',
        'releasedDay': item.releasedDay ?? '',
        'progressType': item.progressType,
        'lastProgress': item.lastProgress,
        'rating': item.rating,
        'image': item.image ?? '',
      });
    }
    return result;
  }
}