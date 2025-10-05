import 'package:flutter/foundation.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/data/repository/type_repository.dart';

class TypeProvider with ChangeNotifier {
  final TypeRepository repository;
  List<TypeModel> _types = [];

  List<TypeModel> get types => _types;

  TypeProvider(this.repository){
    loadTypes();
  }

  Future<void> loadTypes() async {
    _types = await repository.getTypes();
    notifyListeners();
  }
}
