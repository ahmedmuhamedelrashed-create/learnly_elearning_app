import 'package:elearning_app/app.dart';
import 'package:elearning_app/core/di/injection.dart';
import 'package:elearning_app/features/catalog/data/catalog_repository_impl.dart';
import 'package:elearning_app/features/catalog/data/course_fixtures.dart';
import 'package:elearning_app/features/catalog/data/local_catalog_data_source.dart';
import 'package:elearning_app/features/learning/domain/enrolment.dart';
import 'package:elearning_app/features/settings/domain/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

Future<InMemoryProgressRepository> pumpApp(
  WidgetTester tester, {
  Map<String, Enrolment> enrolments = const {},
  AppSettings settings = const AppSettings(),
}) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final progress = InMemoryProgressRepository()..store.addAll(enrolments);
  await configureDependencies(
    catalog: CatalogRepositoryImpl(
      LocalCatalogDataSource(latency: Duration.zero),
    ),
    progress: progress,
    settings: InMemorySettingsRepository(),
    initialSettings: settings,
    initialEnrolments: enrolments,
  );
  await tester.pumpWidget(const App());
  await tester.pumpAndSettle();
  return progress;
}

void main() {
  final course = courseFixtures.first;

  testWidgets('browse lists the catalog and search filters it', (tester) async {
    await pumpApp(tester);
    expect(find.text('Dart Essentials'), findsOneWidget);
    expect(find.text('Git for Teams'), findsOneWidget);
    await tester.enterText(find.byType(SearchBar), 'git');
    await tester.pumpAndSettle();
    expect(find.text('Dart Essentials'), findsNothing);
    expect(find.text('Git for Teams'), findsOneWidget);
  });

  testWidgets('enrol, complete a lesson, progress is saved', (tester) async {
    final repo = await pumpApp(tester);
    await tester.tap(find.text('Dart Essentials'));
    await tester.pumpAndSettle();
    expect(find.text('Enrol'), findsOneWidget);
    await tester.tap(find.text('Enrol'));
    await tester.pumpAndSettle();
    expect(repo.store.containsKey(course.id), isTrue);
    expect(find.textContaining('0% complete'), findsOneWidget);

    await tester.tap(find.text('Types and variables'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark as complete'));
    await tester.pumpAndSettle();
    expect(repo.store[course.id]!.completedLessonIds, ['types-and-vars']);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.textContaining('20% complete'), findsOneWidget);
  });

  testWidgets('quiz is locked until lessons are done', (tester) async {
    await pumpApp(
      tester,
      enrolments: {
        course.id: Enrolment(courseId: course.id, enrolledAt: DateTime(2026)),
      },
    );
    await tester.tap(find.text('My learning'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dart Essentials'));
    await tester.pumpAndSettle();
    expect(find.text('Finish all lessons to unlock the quiz.'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
  });

  testWidgets('take the quiz, pass it, reach 100%', (tester) async {
    final repo = await pumpApp(
      tester,
      enrolments: {
        course.id: Enrolment(
          courseId: course.id,
          enrolledAt: DateTime(2026),
          completedLessonIds: course.lessons.map((l) => l.id).toList(),
        ),
      },
    );
    await tester.tap(find.text('Dart Essentials'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Course quiz'));
    await tester.pumpAndSettle();

    final questions = course.quiz.questions;
    for (final (i, q) in questions.indexed) {
      await tester.tap(find.text(q.options[q.correctIndex].en));
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(i == questions.length - 1 ? 'Submit' : 'Next'),
      );
      await tester.pumpAndSettle();
    }
    expect(find.text('Passed'), findsOneWidget);
    expect(repo.store[course.id]!.attempts.single.passed, isTrue);

    await tester.tap(find.text('Back to course'));
    await tester.pumpAndSettle();
    expect(find.text('Course completed'), findsOneWidget);
  });

  testWidgets('switching to Arabic translates and flips direction', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(find.text('الإعدادات'), findsWidgets);
    final direction = Directionality.of(
      tester.element(find.byType(Scaffold).first),
    );
    expect(direction, TextDirection.rtl);

    await tester.tap(find.text('استعرض'));
    await tester.pumpAndSettle();
    expect(find.text('أساسيات لغة دارت'), findsOneWidget);
  });
}
