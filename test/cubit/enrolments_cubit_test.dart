import 'package:bloc_test/bloc_test.dart';
import 'package:elearning_app/features/catalog/data/course_fixtures.dart';
import 'package:elearning_app/features/learning/domain/quiz_attempt.dart';
import 'package:elearning_app/features/learning/presentation/cubit/enrolments_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  final course = courseFixtures.first;
  late InMemoryProgressRepository repo;

  setUp(() => repo = InMemoryProgressRepository());

  QuizAttempt passing() => QuizAttempt(
    attemptedAt: DateTime(2026),
    correct: 4,
    total: 4,
    passed: true,
    answers: const {},
  );

  Future<EnrolmentsCubit> finishedLessons() async {
    final cubit = EnrolmentsCubit(repo);
    await cubit.enrol(course.id);
    for (final l in course.lessons) {
      await cubit.setLessonCompleted(course.id, l.id, completed: true);
    }
    return cubit;
  }

  test('enrol persists and is idempotent', () async {
    final cubit = EnrolmentsCubit(repo);
    await cubit.enrol(course.id, now: DateTime(2026, 5, 1));
    await cubit.enrol(course.id, now: DateTime(2030));
    expect(cubit.state.isEnrolled(course.id), isTrue);
    expect(repo.store[course.id]!.enrolledAt, DateTime(2026, 5, 1));
  });

  blocTest<EnrolmentsCubit, EnrolmentsState>(
    'lesson completion requires enrolment',
    build: () => EnrolmentsCubit(repo),
    act: (c) =>
        c.setLessonCompleted(course.id, 'types-and-vars', completed: true),
    expect: () => const <EnrolmentsState>[],
  );

  test('completing lessons is saved and survives a restart', () async {
    final cubit = await finishedLessons();
    final restarted = EnrolmentsCubit(
      repo,
      initial: await EnrolmentsCubit.loadInitial(repo),
    );
    expect(restarted.state.of(course.id)!.completedLessonIds.length, 4);
    expect(restarted.state.of(course.id)!.lastLessonId, course.lessons.last.id);
    await cubit.close();
  });

  test('quiz attempt is refused until every lesson is done', () async {
    final cubit = EnrolmentsCubit(repo);
    await cubit.enrol(course.id);
    await cubit.setLessonCompleted(
      course.id,
      course.lessons.first.id,
      completed: true,
    );
    expect(await cubit.recordAttempt(course, passing()), isFalse);
    expect(cubit.state.of(course.id)!.attempts, isEmpty);
  });

  test('quiz attempt is refused when not enrolled', () async {
    final cubit = EnrolmentsCubit(repo);
    expect(await cubit.recordAttempt(course, passing()), isFalse);
  });

  test('attempts accumulate (unlimited retakes)', () async {
    final cubit = await finishedLessons();
    expect(await cubit.recordAttempt(course, passing()), isTrue);
    expect(await cubit.recordAttempt(course, passing()), isTrue);
    expect(repo.store[course.id]!.attempts.length, 2);
  });

  test('rating accepts 1-5 only and needs enrolment', () async {
    final cubit = EnrolmentsCubit(repo);
    await cubit.rate(course.id, 5);
    expect(cubit.state.of(course.id), isNull);
    await cubit.enrol(course.id);
    await cubit.rate(course.id, 0);
    await cubit.rate(course.id, 6);
    expect(cubit.state.of(course.id)!.rating, isNull);
    await cubit.rate(course.id, 4);
    await cubit.rate(course.id, 2); // editable
    expect(cubit.state.of(course.id)!.rating, 2);
  });

  test('unenrol deletes everything for that course', () async {
    final cubit = await finishedLessons();
    await cubit.unenrol(course.id);
    expect(cubit.state.isEnrolled(course.id), isFalse);
    expect(repo.store, isEmpty);
  });

  test(
    'a failed write leaves state unchanged and bumps saveFailures',
    () async {
      final cubit = EnrolmentsCubit(repo);
      repo.failWrites = true;
      await cubit.enrol(course.id);
      expect(cubit.state.isEnrolled(course.id), isFalse);
      expect(cubit.state.saveFailures, 1);
      await cubit.enrol(course.id);
      expect(cubit.state.saveFailures, 2);
    },
  );
}
