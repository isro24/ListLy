import 'package:listly/data/models/type_model.dart';
import 'package:listly/data/datasources/local/type_dao.dart';

class TypeRepository {
  final TypeDao dao;

  TypeRepository(this.dao);

  Future<List<TypeModel>> getTypes() async {
    return await dao.getAllTypes();
  }
}
