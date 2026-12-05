import 'course.dart';

/// The seam between the app and wherever courses come from. The shipped
/// implementation reads a bundled fixture; a Dio-backed one is documented in
/// docs/06-data-flow.md and sketched in `RemoteCatalogDataSource`.
abstract interface class CatalogRepository {
  Future<List<Course>> getCourses();

  Future<Course?> getCourse(String id);
}
