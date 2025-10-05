import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isUnlocked = false;
  bool get isUnlocked => _isUnlocked;

  void unlock() {
    if (!_isUnlocked) {
      _isUnlocked = true;
      notifyListeners();
    }
  }
}