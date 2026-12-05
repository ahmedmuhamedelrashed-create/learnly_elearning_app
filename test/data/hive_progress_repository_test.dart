import 'dart:io';

import 'package:elearning_app/features/learning/data/hive_progress_repository.dart';
import 'package:elearning_app/features/learning/domain/enrolment.dart';
import 'package:elearning_app/features/learning/domain/quiz_attempt.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('hive_test');
    Hive.init(dir.path);
  });

  tearDown(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  final enrolment = Enrolment(
    courseId: 'c1',
    enrolledAt: DateTime.utc(2026, 3, 3),
    completedLessonIds: const ['a', 'b'],
    lastLessonId: 'b',
    rating: 5,
    attempts: [
      QuizAttempt(
        attemptedAt: DateTime.utc(2026, 3, 4),
        correct: 3,
        total: 4,
        passed: true,
        answers: const {'q1': 1, 'q2': 0},
      ),
    ],
  );

  test(
    'data written in one session is read back after closing and reopening',
    () async {
      var repo = HiveProgressRepository(
        await Hive.openBox<String>('enrolments'),
      );
      await repo.save(enrolment);
      await Hive.close();

      Hive.init(dir.path);
      repo = HiveProgressRepository(await Hive.openBox<String>('enrolments'));
      final loaded = await repo.loadAll();
      expect(loaded['c1'], enrolment);
    },
  );

  test('delete removes the entry', () async {
    final repo = HiveProgressRepository(
      await Hive.openBox<String>('enrolments'),
    );
    await repo.save(enrolment);
    await repo.delete('c1');
    expect(await repo.loadAll(), isEmpty);
  });

  test('a corrupt entry is dropped without losing the others', () async {
    final box = await Hive.openBox<String>('enrolments');
    final repo = HiveProgressRepository(box);
    await repo.save(enrolment);
    await box.put('bad', '{not json');
    final loaded = await repo.loadAll();
    expect(loaded.keys, ['c1']);
    expect(box.containsKey('bad'), isFalse);
  });
}
