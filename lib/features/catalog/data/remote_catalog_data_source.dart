import 'package:dio/dio.dart';

import '../../../core/l10n/localized_text.dart';
import '../domain/course.dart';
import 'catalog_data_source.dart';

/// NOT registered by default (no backend exists for this app). To use it,
/// pass it to `CatalogRepositoryImpl` in `core/di/injection.dart` and
/// document the endpoint contract below.
///
/// Expected `GET {baseUrl}/courses` body: a JSON array of courses, where every
/// human-readable field is `{ "en": "...", "ar": "..." }`. See
/// docs/06-data-flow.md for the full shape.
class RemoteCatalogDataSource implements CatalogDataSource {
  RemoteCatalogDataSource(this._dio);

  final Dio _dio;

  @override
  Future<List<Course>> fetchCourses() async {
    final response = await _dio.get<List<dynamic>>('/courses');
    return (response.data ?? const [])
        .map((json) => _course(Map<String, dynamic>.from(json as Map)))
        .toList();
  }

  Course _course(Map<String, dynamic> j) => Course(
    id: j['id'] as String,
    title: LocalizedText.fromJson(Map.from(j['title'] as Map)),
    description: LocalizedText.fromJson(Map.from(j['description'] as Map)),
    category: LocalizedText.fromJson(Map.from(j['category'] as Map)),
    level: CourseLevel.values.byName(j['level'] as String),
    instructor: j['instructor'] as String,
    seedRatingAverage: (j['ratingAverage'] as num).toDouble(),
    seedRatingCount: j['ratingCount'] as int,
    lessons: (j['lessons'] as List)
        .map((l) => _lesson(Map<String, dynamic>.from(l as Map)))
        .toList(),
    quiz: Quiz(
      passPercent: (j['quiz']['passPercent'] as int?) ?? 70,
      questions: (j['quiz']['questions'] as List)
          .map((q) => _question(Map<String, dynamic>.from(q as Map)))
          .toList(),
    ),
  );

  Lesson _lesson(Map<String, dynamic> j) => Lesson(
    id: j['id'] as String,
    title: LocalizedText.fromJson(Map.from(j['title'] as Map)),
    body: LocalizedText.fromJson(Map.from(j['body'] as Map)),
    minutes: j['minutes'] as int,
  );

  Question _question(Map<String, dynamic> j) => Question(
    id: j['id'] as String,
    prompt: LocalizedText.fromJson(Map.from(j['prompt'] as Map)),
    options: (j['options'] as List)
        .map((o) => LocalizedText.fromJson(Map.from(o as Map)))
        .toList(),
    correctIndex: j['correctIndex'] as int,
    explanation: LocalizedText.fromJson(Map.from(j['explanation'] as Map)),
  );
}
