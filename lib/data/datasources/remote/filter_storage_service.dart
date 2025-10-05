import 'package:listly/presentation/pages/home/main/widgets/home_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:listly/data/models/type_model.dart';
import 'package:listly/data/models/genre_model.dart';
import 'package:collection/collection.dart';

class FilterStorageService {
  Future<void> saveFilters({
    required SortField field,
    required SortOrder order,
    String? userStatus,
    TypeModel? type,
    GenreModel? genre,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedField', field.name);
    await prefs.setString('selectedOrder', order.name);
    await prefs.setString('selectedUserStatus', userStatus ?? '');
    await prefs.setInt('selectedTypeId', type?.id ?? -1);
    await prefs.setInt('selectedGenreId', genre?.id ?? -1);
  }

  Future<Map<String, dynamic>> loadFilters({
    required List<TypeModel> types,
    required List<GenreModel> genres,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final fieldStr = prefs.getString('selectedField');
    final orderStr = prefs.getString('selectedOrder');
    final userStatus = prefs.getString('selectedUserStatus');
    final typeId = prefs.getInt('selectedTypeId') ?? -1;
    final genreId = prefs.getInt('selectedGenreId') ?? -1;

    final type = types.firstWhereOrNull((t) => t.id == typeId);
    final genre = genres.firstWhereOrNull((g) => g.id == genreId);

    return {
      'field': SortField.values.firstWhere(
        (f) => f.name == fieldStr,
        orElse: () => SortField.updated,
      ),
      'order': SortOrder.values.firstWhere(
        (o) => o.name == orderStr,
        orElse: () => SortOrder.descending,
      ),
      'userStatus': userStatus != null && userStatus.isNotEmpty ? userStatus : null,
      'type': type,
      'genre': genre,
    };
  }

  Future<void> clearFilters() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('selectedField');
    await prefs.remove('selectedOrder');
    await prefs.remove('selectedUserStatus');
    await prefs.remove('selectedTypeId');
    await prefs.remove('selectedGenreId');
  }
}
