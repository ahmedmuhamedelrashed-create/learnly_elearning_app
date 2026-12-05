import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../domain/enrolment.dart';
import '../domain/progress_repository.dart';

/// One Hive entry per enrolment: key = courseId, value = JSON string.
/// JSON strings instead of generated TypeAdapters: no codegen step, and the
/// stored format is readable and versionable by hand.
class HiveProgressRepository implements ProgressRepository {
  HiveProgressRepository(this._box);

  static const boxName = 'enrolments';

  final Box<String> _box;

  @override
  Future<Map<String, Enrolment>> loadAll() async {
    final result = <String, Enrolment>{};
    for (final key in _box.keys) {
      try {
        final json = jsonDecode(_box.get(key as String)!) as Map;
        result[key] = Enrolment.fromJson(Map<String, dynamic>.from(json));
      } catch (_) {
        // A corrupt entry must not lock the user out of every other course.
        await _box.delete(key);
      }
    }
    return result;
  }

  @override
  Future<void> save(Enrolment enrolment) =>
      _box.put(enrolment.courseId, jsonEncode(enrolment.toJson()));

  @override
  Future<void> delete(String courseId) => _box.delete(courseId);
}
