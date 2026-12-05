import 'package:elearning_app/features/catalog/data/course_fixtures.dart';
import 'package:elearning_app/features/learning/domain/course_progress.dart';
import 'package:elearning_app/features/learning/domain/enrolment.dart';
import 'package:elearning_app/features/learning/domain/quiz_attempt.dart';
import 'package:elearning_app/features/learning/domain/rating_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final course = courseFixtures.first; // 4 lessons + quiz = 5 units
  final ids = course.lessons.map((l) => l.id).toList();
  final enrolled = Enrolment(courseId: course.id, enrolledAt: DateTime(2026));

  QuizAttempt attempt({required bool passed, int correct = 4}) => QuizAttempt(
    attemptedAt: DateTime(2026),
    correct: correct,
    total: 4,
    passed: passed,
    answers: const {},
  );

  test('not enrolled or fresh enrolment is 0%', () {
    expect(ProgressCalculator.compute(course, null).percent, 0);
    final p = ProgressCalculator.compute(course, enrolled);
    expect(p.percent, 0);
    expect(p.nextLessonId, ids.first);
    expect(p.quizUnlocked, isFalse);
  });

  test('each lesson adds one unit; quiz is the last unit', () {
    var e = enrolled;
    final expected = [20, 40, 60, 80];
    for (var i = 0; i < 4; i++) {
      e = e.withLessonCompleted(ids[i]);
      expect(ProgressCalculator.compute(course, e).percent, expected[i]);
    }
    final all = ProgressCalculator.compute(course, e);
    expect(all.quizUnlocked, isTrue);
    expect(all.isCompleted, isFalse);
    expect(all.nextLessonId, isNull);

    final passed = ProgressCalculator.compute(
      course,
      e.copyWith(attempts: [attempt(passed: true)]),
    );
    expect(passed.percent, 100);
    expect(passed.isCompleted, isTrue);
  });

  test('completing the same lesson twice does not double count', () {
    final e = enrolled.withLessonCompleted(ids[0]).withLessonCompleted(ids[0]);
    expect(e.completedLessonIds, [ids[0]]);
    expect(ProgressCalculator.compute(course, e).completedLessons, 1);
  });

  test('un-completing a lesson lowers progress and re-locks the quiz', () {
    var e = enrolled;
    for (final id in ids) {
      e = e.withLessonCompleted(id);
    }
    e = e.withLessonReopened(ids[1]);
    final p = ProgressCalculator.compute(course, e);
    expect(p.completedLessons, 3);
    expect(p.quizUnlocked, isFalse);
    expect(p.nextLessonId, ids[1]);
  });

  test('unknown lesson ids from an older catalog are ignored', () {
    final e = enrolled.withLessonCompleted('removed-lesson');
    expect(ProgressCalculator.compute(course, e).percent, 0);
  });

  test('failed attempts do not count; best score is tracked', () {
    final e = enrolled.copyWith(
      attempts: [
        attempt(passed: false, correct: 1),
        attempt(passed: false, correct: 2),
      ],
    );
    final p = ProgressCalculator.compute(course, e);
    expect(p.quizPassed, isFalse);
    expect(p.bestScorePercent, 50);
    expect(p.attemptCount, 2);
  });

  test('percent floors: 5 of 6 units is 83, never 100', () {
    // third fixture course has 4 lessons too; emulate 6 units via arithmetic
    const p = CourseProgress(
      completedLessons: 4,
      totalLessons: 5,
      quizPassed: true,
      bestScorePercent: 100,
      attemptCount: 1,
      nextLessonId: null,
    );
    expect(p.percent, 83);
  });

  test('rating summary folds the user vote into the catalog average', () {
    final base = RatingSummary.of(course, null);
    expect(base.count, course.seedRatingCount);
    final withVote = RatingSummary.of(course, 1);
    expect(withVote.count, course.seedRatingCount + 1);
    expect(withVote.average, lessThan(base.average));
  });
}
