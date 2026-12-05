import '../domain/course.dart';
import 'catalog_data_source.dart';
import 'course_fixtures.dart';

/// Serves the bundled fixture. The small delay mimics I/O so loading states
/// are real code paths in the UI and in tests.
class LocalCatalogDataSource implements CatalogDataSource {
  LocalCatalogDataSource({this.latency = const Duration(milliseconds: 250)});

  final Duration latency;

  @override
  Future<List<Course>> fetchCourses() async {
    await Future<void>.delayed(latency);
    return courseFixtures;
  }
}
