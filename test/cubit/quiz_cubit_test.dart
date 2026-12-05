import 'package:elearning_app/features/catalog/data/course_fixtures.dart';
import 'package:elearning_app/features/learning/presentation/cubit/enrolments_cubit.dart';
import 'package:elearning_app/features/quiz/presentation/cubit/quiz_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  final course = courseFixtures.first;
  late InMemoryProgressRepository repo;
  late EnrolmentsCubit enrolments;
  late QuizCubit quiz;

  setUp(() async {
    repo = InMemoryProgressRepository();
    enrolments = EnrolmentsCubit(repo);
    await enrolments.enrol(course.id);
    for (final l in course.lessons) {
      await enrolments.setLessonCompleted(course.id, l.id, completed: true);
    }
    quiz = QuizCubit(
      course: course,
      enrolments: enrolments,
      clock: () => DateTime(2026, 2, 2),
    );
  });

  void answerAll({required bool correct}) {
    for (final q in course.quiz.questions) {
      quiz.select(q.id, correct ? q.correctIndex : (q.correctIndex + 1) % 3);
    }
  }

  test('submit is ignored until every question is answered', () async {
    quiz.select(course.quiz.questions.first.id, 0);
    await quiz.submit();
    expect(quiz.state, isA<QuizInProgress>());
    expect(repo.store[course.id]!.attempts, isEmpty);
  });

  test('changing an answer replaces it', () {
    final id = course.quiz.questions.first.id;
    quiz.select(id, 0);
    quiz.select(id, 2);
    expect((quiz.state as QuizInProgress).answers[id], 2);
  });

  test('passing submit records one attempt and shows the result', () async {
    answerAll(correct: true);
    await quiz.submit();
    final s = quiz.state as QuizResult;
    expect(
      (s.attempt.scorePercent, s.attempt.passed, s.recorded),
      (100, true, true),
    );
    expect(s.attempt.attemptedAt, DateTime(2026, 2, 2));
    expect(repo.store[course.id]!.attempts.length, 1);
  });

  test('failing then retrying records both; best score wins', () async {
    answerAll(correct: false);
    await quiz.submit();
    expect((quiz.state as QuizResult).attempt.passed, isFalse);
    quiz.retry();
    expect((quiz.state as QuizInProgress).answers, isEmpty);
    answerAll(correct: true);
    await quiz.submit();
    expect(repo.store[course.id]!.attempts.map((a) => a.passed), [false, true]);
  });

  test('result is shown but flagged when the write fails', () async {
    repo.failWrites = true;
    answerAll(correct: true);
    await quiz.submit();
    expect((quiz.state as QuizResult).recorded, isFalse);
    expect(repo.store[course.id]!.attempts, isEmpty);
  });

  test('leaving mid-quiz records nothing', () async {
    quiz.select(course.quiz.questions.first.id, 0);
    await quiz.close();
    expect(repo.store[course.id]!.attempts, isEmpty);
  });
}
