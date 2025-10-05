import 'dart:convert';
import 'dart:io';

import 'package:listly/data/datasources/local/item_dao.dart';
import 'package:listly/data/models/item_model.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:listly/data/datasources/remote/image_storage_service.dart';
import 'package:path_provider/path_provider.dart';

class ItemRepository {
  final ItemDao dao;

  final ImageStorageService storageService; 

  ItemRepository(this.dao, this.storageService);

  Future<List<ItemModel>> getAllItems() async {
    return await dao.getAllItems();
  }

  Future<int> insertItem(ItemModel item, {File? imageFile, File? bannerImageFile}) async {
    String? permanentImagePath;
    String? permanentBannerPath;

    if (imageFile != null) {
      permanentImagePath = await storageService.saveImage(imageFile);
    }
    if (bannerImageFile != null) {
      permanentBannerPath = await storageService.saveImage(bannerImageFile);
    }

    final itemToInsert = item.copyWith(
      image: permanentImagePath,
      bannerImage: permanentBannerPath,
    );

    return await dao.insertItem(itemToInsert);
  }

  Future<void> deleteItem(int id) async {
    final itemToDelete = await dao.getItemById(id);

    if (itemToDelete?.image != null) {
      await storageService.deleteImage(itemToDelete!.image);
    }
    if (itemToDelete?.bannerImage != null) {
      await storageService.deleteImage(itemToDelete!.bannerImage);
    }

    await dao.deleteItem(id);
  }

  Future<void> updateItem(ItemModel item, {File? imageFile, File? bannerImageFile}) async {
    final oldItem = await dao.getItemById(item.id!);
    String? newImagePath = oldItem?.image;
    String? newBannerPath = oldItem?.bannerImage;

    if (imageFile != null) {
      if (oldItem?.image != null) {
        await storageService.deleteImage(oldItem!.image);
      }
      newImagePath = await storageService.saveImage(imageFile);
    } else if (item.image == null && oldItem?.image != null) {
      await storageService.deleteImage(oldItem!.image);
      newImagePath = null;
    }

    if (bannerImageFile != null) {
      if (oldItem?.bannerImage != null) {
        await storageService.deleteImage(oldItem!.bannerImage);
      }
      newBannerPath = await storageService.saveImage(bannerImageFile);
    } else if (item.bannerImage == null && oldItem?.bannerImage != null) {
      await storageService.deleteImage(oldItem!.bannerImage);
      newBannerPath = null;
    }

    final itemToUpdate = item.copyWith(
      image: newImagePath,
      bannerImage: newBannerPath,
      updatedAt: DateTime.now(),
      isSynced: false,
    );

    await dao.updateItem(itemToUpdate);
  }
  Future<Map<String, dynamic>> getFullBackupData() async {
    final items = await dao.getAllFromTable('items');
    final itemGenres = await dao.getAllFromTable('item_genres');
    final types = await dao.getAllFromTable('types');
    final genres = await dao.getAllFromTable('genres');

    final processedItems = <Map<String, dynamic>>[];

     for (var itemMap in items) {
      final mutableItem = Map<String, dynamic>.from(itemMap);
      
      final imagePath = mutableItem['image'] as String?;
      if (imagePath != null && imagePath.isNotEmpty) {
        final file = File(imagePath);
        if (await file.exists()) {
          final imageBytes = await file.readAsBytes();
          mutableItem['image'] = base64Encode(imageBytes); 
        } else {
          mutableItem['image'] = null; 
        }
      }

      final bannerPath = mutableItem['bannerImage'] as String?;
      if (bannerPath != null && bannerPath.isNotEmpty) {
        final file = File(bannerPath);
        if (await file.exists()) {
          final imageBytes = await file.readAsBytes();
          mutableItem['bannerImage'] = base64Encode(imageBytes); 
        } else {
          mutableItem['bannerImage'] = null;
        }
      }
      processedItems.add(mutableItem);
    }

    return {
      'items': processedItems,
      'item_genres': itemGenres,
      'types': types,
      'genres': genres,
    };
  }

  Future<void> deleteAllUserData() async {
    await dao.clearUserTables();
  }

  Future<void> restoreData(Map<String, dynamic> backupData, RestoreStrategy strategy) async {

    final appDir = await getApplicationDocumentsDirectory();

    if (backupData.containsKey('items')) {
      final List<Map<String, dynamic>> items = List<Map<String, dynamic>>.from(backupData['items']);

      for (var itemMap in items) {
        final base64Image = itemMap['image'] as String?;
        if (base64Image != null && base64Image.isNotEmpty) {
          try {
            final imageBytes = base64Decode(base64Image);
            final newImagePath = '${appDir.path}/img_${DateTime.now().millisecondsSinceEpoch}_${items.indexOf(itemMap)}.jpg';
            final newFile = File(newImagePath);
            await newFile.writeAsBytes(imageBytes);
            itemMap['image'] = newFile.path; 
          } catch (e) {
            itemMap['image'] = null; 
          }
        }
        
        final base64Banner = itemMap['bannerImage'] as String?;
        if (base64Banner != null && base64Banner.isNotEmpty) {
           try {
            final imageBytes = base64Decode(base64Banner);
            final newBannerPath = '${appDir.path}/banner_${DateTime.now().millisecondsSinceEpoch}_${items.indexOf(itemMap)}.jpg';
            final newFile = File(newBannerPath);
            await newFile.writeAsBytes(imageBytes);
            itemMap['bannerImage'] = newFile.path; 
          } catch (e) {
            itemMap['bannerImage'] = null;
          }
        }
      }
    }

    if (strategy == RestoreStrategy.wipeAndReplace) {
      await dao.clearUserTables();
    }

    final bool shouldOverwrite = (strategy != RestoreStrategy.mergeSkip);

    if (backupData.containsKey('items')) {
      await dao.upsertItems(
        List<Map<String, dynamic>>.from(backupData['items']),
        overwrite: shouldOverwrite,
      );
    }

    if (backupData.containsKey('types')) {
      await dao.batchInsert('types', List<Map<String, dynamic>>.from(backupData['types']));
    }
    if (backupData.containsKey('genres')) {
      await dao.batchInsert('genres', List<Map<String, dynamic>>.from(backupData['genres']));
    }
    if (backupData.containsKey('item_genres')) {
      await dao.batchInsert('item_genres', List<Map<String, dynamic>>.from(backupData['item_genres']));
    }
}

  Future<bool> isDuplicateTitleType(String title, int typeId, {int? excludeItemId}) async {
    final dbItems = await getAllItems(); 
    for (var item in dbItems) {
      if (item.title.toLowerCase() == title.toLowerCase() &&
          item.typeId == typeId &&
          item.id != excludeItemId) {
        return true; 
      }
    }
    return false;
  }

  Future<void> setPinStatus(List<int> ids, bool isPinned) async {
    await dao.setPinStatus(ids, isPinned);
  }
}