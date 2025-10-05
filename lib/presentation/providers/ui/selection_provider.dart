import 'package:flutter/material.dart';
import 'package:listly/presentation/providers/items/item_provider.dart';
import 'package:provider/provider.dart';

class SelectionProvider with ChangeNotifier {
  final Set<int> _selectedItems = {};

  Set<int> get selectedItems => _selectedItems;
  bool get inSelectionMode => _selectedItems.isNotEmpty;

  void toggleItem(int itemId) {
    if (_selectedItems.contains(itemId)) {
      _selectedItems.remove(itemId);
    } else {
      _selectedItems.add(itemId);
    }
    notifyListeners();
  }

  void selectAll(Set<int> allItemIds) {
    if (_selectedItems.length == allItemIds.length) {
      _selectedItems.clear();
    } else {
      _selectedItems.addAll(allItemIds);
    }
    notifyListeners();
  }

  void clearSelection() {
    _selectedItems.clear();
    notifyListeners();
  }

  Future<int> performDeleteSelectedItems(BuildContext context) async {
    if (_selectedItems.isEmpty) return 0;

    final itemProvider = context.read<ItemProvider>();
    final itemsToDelete = List<int>.from(_selectedItems);
    await itemProvider.deleteMultipleItems(itemsToDelete);
    
    final deletedCount = itemsToDelete.length;
    
    clearSelection();

    return deletedCount;
  }

  Future<void> performPinAction(BuildContext context, {required bool pin}) async {
    if (_selectedItems.isEmpty) return;
    
    final itemProvider = context.read<ItemProvider>();
    await itemProvider.setPinStatusForItems(Set<int>.from(_selectedItems), pin);

    clearSelection();
  }
}