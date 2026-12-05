import '../domain/course.dart';

/// Where the repository gets raw courses from: bundled fixture or HTTP.
abstract interface class CatalogDataSource {
  Future<List<Course>> fetchCourses();
}
