import 'package:go_router/go_router.dart';

import '../../features/catalog/presentation/pages/browse_page.dart';
import '../../features/catalog/presentation/pages/course_detail_page.dart';
import '../../features/learning/presentation/pages/lesson_page.dart';
import '../../features/learning/presentation/pages/my_learning_page.dart';
import '../../features/quiz/presentation/pages/quiz_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import 'app_shell.dart';

abstract final class AppRoutes {
  static const browse = '/browse';
  static const learning = '/learning';
  static const settings = '/settings';
  static String course(String id) => '/course/$id';
  static String lesson(String courseId, String lessonId) =>
      '/course/$courseId/lesson/$lessonId';
  static String quiz(String courseId) => '/course/$courseId/quiz';
}

GoRouter buildRouter() => GoRouter(
  initialLocation: AppRoutes.browse,
  routes: [
    // Three tabs, each with its own preserved navigation stack.
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.browse,
              builder: (_, _) => const BrowsePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.learning,
              builder: (_, _) => const MyLearningPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.settings,
              builder: (_, _) => const SettingsPage(),
            ),
          ],
        ),
      ],
    ),
    // Course screens sit outside the shell so they cover the tab bar and
    // can be reached from Browse and My learning alike.
    GoRoute(
      path: '/course/:courseId',
      builder: (_, state) =>
          CourseDetailPage(courseId: state.pathParameters['courseId']!),
      routes: [
        GoRoute(
          path: 'lesson/:lessonId',
          builder: (_, state) => LessonPage(
            courseId: state.pathParameters['courseId']!,
            lessonId: state.pathParameters['lessonId']!,
          ),
        ),
        GoRoute(
          path: 'quiz',
          builder: (_, state) =>
              QuizPage(courseId: state.pathParameters['courseId']!),
        ),
      ],
    ),
  ],
);
