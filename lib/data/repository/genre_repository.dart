import 'package:listly/data/datasources/local/genre_dao.dart';
import 'package:listly/data/models/genre_model.dart';

class GenreRepository {
  final GenreDao _dao;

  GenreRepository(this._dao);

  Future<List<GenreModel>> getAllGenres() async => await _dao.getAllGenres();

}
