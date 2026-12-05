import 'package:equatable/equatable.dart';

import '../../catalog/domain/course.dart';
import 'enrolment.dart';

/// Derived view of an enrolment against its course. Never stored: storing a
/// percentage next to the lesson ids would give two sources of truth.
class CourseProgress extends Equatable {
  const CourseProgress({
    required this.completedLessons,
    required this.totalLessons,
    required this.quizPassed,
    required this.bestScorePercent,
    required this.attemptCount,
    required this.nextLessonId,
  });

  final int completedLessons;
  final int totalLessons;
  final bool quizPassed;
  final int? bestScorePercent;
  final int attemptCount;

  /// First lesson not yet completed, or null when all are done.
  final String? nextLessonId;

  /// The quiz counts as one extra unit of work: lessons + 1.
  int get totalUnits => totalLessons + 1;
  int get doneUnits => completedLessons + (quizPassed ? 1 : 0);

  /// Floored, so 100 appears only when everything is truly done
  /// (e.g. 4 of 5 units is 80, 5 of 6 is 83, never rounded up to 100).
  int get percent => (doneUnits * 100 ~/ totalUnits);

  bool get allLessonsDone => completedLessons == totalLessons;
  bool get quizUnlocked => allLessonsDone;
  bool get isCompleted => doneUnits == totalUnits;

  @override
  List<Object?> get props => [
    completedLessons,
    totalLessons,
    quizPassed,
    bestScorePercent,
    attemptCount,
    nextLessonId,
  ];
}

abstract final class ProgressCalculator {
  /// Pure function: same inputs, same output, trivially unit-testable.
  /// Lesson ids that no longer exist in the catalog are ignored so a catalog
  /// update can never push progress above 100%.
  static CourseProgress compute(Course course, Enrolment? enrolment) {
    final done = enrolment?.completedLessonIds.toSet() ?? const <String>{};
    final lessonIds = course.lessons.map((l) => l.id).toList();
    final completed = lessonIds.where(done.contains).length;
    String? next;
    for (final id in lessonIds) {
      if (!done.contains(id)) {
        next = id;
        break;
      }
    }
    final attempts = enrolment?.attempts ?? const [];
    int? best;
    for (final a in attempts) {
      if (best == null || a.scorePercent > best) best = a.scorePercent;
    }
    return CourseProgress(
      completedLessons: completed,
      totalLessons: lessonIds.length,
      quizPassed: attempts.any((a) => a.passed),
      bestScorePercent: best,
      attemptCount: attempts.length,
      nextLessonId: next,
    );
  }
}
