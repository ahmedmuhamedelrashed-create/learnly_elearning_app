import '../domain/catalog_repository.dart';
import '../domain/course.dart';
import 'catalog_data_source.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl(this._source);

  final CatalogDataSource _source;
  List<Course>? _cache;

  @override
  Future<List<Course>> getCourses() async =>
      _cache ??= await _source.fetchCourses();

  @override
  Future<Course?> getCourse(String id) async {
    final courses = await getCourses();
    for (final c in courses) {
      if (c.id == id) return c;
    }
    return null;
  }
}
