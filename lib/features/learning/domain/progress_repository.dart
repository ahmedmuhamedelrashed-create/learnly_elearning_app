import 'enrolment.dart';

/// Persistence port for the user's learning state, keyed by course id.
abstract interface class ProgressRepository {
  Future<Map<String, Enrolment>> loadAll();

  Future<void> save(Enrolment enrolment);

  Future<void> delete(String courseId);
}
