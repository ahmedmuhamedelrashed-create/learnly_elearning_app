import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../../../core/router/app_router.dart';
import '../../../catalog/domain/course.dart';
import '../../../catalog/presentation/widgets/course_scope.dart';
import '../cubit/enrolments_cubit.dart';

class LessonPage extends StatelessWidget {
  const LessonPage({super.key, required this.courseId, required this.lessonId});

  final String courseId;
  final String lessonId;

  @override
  Widget build(BuildContext context) => CourseScope(
    courseId: courseId,
    builder: (context, course) {
      final lesson = course.lessonById(lessonId);
      if (lesson == null) {
        return Scaffold(
          appBar: AppBar(),
          body: Center(child: Text(context.l10n.courseNotFound)),
        );
      }
      return _LessonView(course: course, lesson: lesson);
    },
  );
}

class _LessonView extends StatefulWidget {
  const _LessonView({required this.course, required this.lesson});

  final Course course;
  final Lesson lesson;

  @override
  State<_LessonView> createState() => _LessonViewState();
}

class _LessonViewState extends State<_LessonView> {
  @override
  void initState() {
    super.initState();
    // Remember the resume point. Fire-and-forget: it is a convenience, and a
    // failed write here raises the global save-failed snackbar anyway.
    context.read<EnrolmentsCubit>().openLesson(
      widget.course.id,
      widget.lesson.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final course = widget.course;
    final lesson = widget.lesson;
    final index = course.lessons.indexOf(lesson);
    final previous = index > 0 ? course.lessons[index - 1] : null;
    final next = index < course.lessons.length - 1
        ? course.lessons[index + 1]
        : null;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(context.tr(course.title))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.lessonLabel(index + 1), style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Text(context.tr(lesson.title), style: theme.textTheme.headlineSmall),
          const SizedBox(height: 16),
          Text(context.tr(lesson.body), style: theme.textTheme.bodyLarge),
          const SizedBox(height: 24),
          BlocBuilder<EnrolmentsCubit, EnrolmentsState>(
            builder: (context, state) {
              final enrolment = state.of(course.id);
              if (enrolment == null) return Text(l10n.enrolToUnlock);
              final done = enrolment.isLessonCompleted(lesson.id);
              return done
                  ? OutlinedButton.icon(
                      icon: const Icon(Icons.undo),
                      label: Text(l10n.markIncomplete),
                      onPressed: () =>
                          context.read<EnrolmentsCubit>().setLessonCompleted(
                            course.id,
                            lesson.id,
                            completed: false,
                          ),
                    )
                  : FilledButton.icon(
                      icon: const Icon(Icons.check),
                      label: Text(l10n.markComplete),
                      onPressed: () =>
                          context.read<EnrolmentsCubit>().setLessonCompleted(
                            course.id,
                            lesson.id,
                            completed: true,
                          ),
                    );
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (previous != null)
                TextButton.icon(
                  icon: const Icon(Icons.arrow_back),
                  label: Text(l10n.previous),
                  onPressed: () => context.pushReplacement(
                    AppRoutes.lesson(course.id, previous.id),
                  ),
                ),
              const Spacer(),
              if (next != null)
                TextButton.icon(
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(l10n.next),
                  onPressed: () => context.pushReplacement(
                    AppRoutes.lesson(course.id, next.id),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
