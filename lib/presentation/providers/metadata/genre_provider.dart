import 'package:flutter/foundation.dart';
import 'package:listly/data/models/genre_model.dart';
import 'package:listly/data/repository/genre_repository.dart';

class GenreProvider with ChangeNotifier {
  final GenreRepository repository;

  List<GenreModel> _genres = [];
  List<GenreModel> get genres => _genres;

  GenreProvider(this.repository){
    loadGenres();
  }

  Future<void> loadGenres() async {
    _genres = await repository.getAllGenres();
    notifyListeners();
  }
}
