import 'package:flutter/material.dart';

class ScaffoldProvider with ChangeNotifier {
  PreferredSizeWidget? _appBar;
  Widget? _bottomBar;

  PreferredSizeWidget? get appBar => _appBar;
  Widget? get bottomBar => _bottomBar;

  void setScaffold({
    PreferredSizeWidget? appBar,
    Widget? bottomBar,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _appBar = appBar;
      _bottomBar = bottomBar;
      notifyListeners();
    });
  }

  void clear() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _appBar = null;
      _bottomBar = null;
      notifyListeners();
    });
  }
}
