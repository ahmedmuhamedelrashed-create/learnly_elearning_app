import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../../../core/router/app_router.dart';
import '../../../learning/domain/course_progress.dart';
import '../../../learning/domain/rating_summary.dart';
import '../../../learning/presentation/cubit/enrolments_cubit.dart';
import '../../../learning/presentation/widgets/progress_summary.dart';
import '../../../learning/presentation/widgets/rating_stars.dart';
import '../../domain/course.dart';
import '../widgets/course_scope.dart';
import '../widgets/level_label.dart';

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context) => CourseScope(
    courseId: courseId,
    builder: (context, course) => _CourseDetail(course: course),
  );
}

class _CourseDetail extends StatelessWidget {
  const _CourseDetail({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final cubit = context.read<EnrolmentsCubit>();
    return Scaffold(
      appBar: AppBar(
        actions: [
          BlocSelector<EnrolmentsCubit, EnrolmentsState, bool>(
            selector: (s) => s.isEnrolled(course.id),
            builder: (context, enrolled) => enrolled
                ? PopupMenuButton<void>(
                    itemBuilder: (_) => [
                      PopupMenuItem(
                        onTap: () => _confirmUnenrol(context),
                        child: Text(l10n.unenrol),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: BlocBuilder<EnrolmentsCubit, EnrolmentsState>(
        builder: (context, state) {
          final enrolment = state.of(course.id);
          final progress = ProgressCalculator.compute(course, enrolment);
          final rating = RatingSummary.of(course, enrolment?.rating);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                context.tr(course.category),
                style: theme.textTheme.labelLarge,
              ),
              const SizedBox(height: 4),
              Text(
                context.tr(course.title),
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(l10n.instructorBy(course.instructor)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(course.level.label(context)),
                  Text(l10n.lessonsCount(course.lessons.length)),
                  Text(l10n.minutesShort(course.totalMinutes)),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.amber.shade700),
                      Text(
                        l10n.ratingSummary(
                          rating.average.toStringAsFixed(1),
                          rating.count,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(context.tr(course.description)),
              const SizedBox(height: 16),
              if (enrolment == null)
                FilledButton(
                  onPressed: () => cubit.enrol(course.id),
                  child: Text(l10n.enrol),
                )
              else ...[
                ProgressSummary(progress: progress),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => context.push(_continueTarget(progress)),
                  child: Text(
                    progress.completedLessons == 0 &&
                            enrolment.lastLessonId == null
                        ? l10n.startCourse
                        : l10n.continueLearning,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Text(l10n.lessonsHeader, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              for (final (i, lesson) in course.lessons.indexed)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    enrolment?.isLessonCompleted(lesson.id) ?? false
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: enrolment?.isLessonCompleted(lesson.id) ?? false
                        ? theme.colorScheme.primary
                        : null,
                  ),
                  title: Text(context.tr(lesson.title)),
                  subtitle: Text(
                    '${l10n.lessonLabel(i + 1)} · ${l10n.minutesShort(lesson.minutes)}',
                  ),
                  onTap: () =>
                      context.push(AppRoutes.lesson(course.id, lesson.id)),
                ),
              const SizedBox(height: 16),
              _QuizTile(
                course: course,
                hasEnrolment: enrolment != null,
                progress: progress,
              ),
              if (enrolment != null) ...[
                const SizedBox(height: 24),
                Text(l10n.rateCourse, style: theme.textTheme.titleMedium),
                RatingStars(
                  value: enrolment.rating ?? 0,
                  onChanged: (stars) => cubit.rate(course.id, stars),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  String _continueTarget(CourseProgress progress) {
    final next = progress.nextLessonId;
    return next != null
        ? AppRoutes.lesson(course.id, next)
        : AppRoutes.quiz(course.id);
  }

  Future<void> _confirmUnenrol(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<EnrolmentsCubit>();
    // PopupMenuItem.onTap runs while the menu is closing; wait a frame.
    await Future<void>.delayed(Duration.zero);
    if (!context.mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.unenrolTitle),
        content: Text(l10n.unenrolBody),
        actions: [
          TextButton(onPressed: () => ctx.pop(false), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () => ctx.pop(true),
            child: Text(l10n.unenrol),
          ),
        ],
      ),
    );
    if (ok ?? false) await cubit.unenrol(course.id);
  }
}

class _QuizTile extends StatelessWidget {
  const _QuizTile({
    required this.course,
    required this.hasEnrolment,
    required this.progress,
  });

  final Course course;
  final bool hasEnrolment;
  final CourseProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unlocked = hasEnrolment && progress.quizUnlocked;
    final best = progress.bestScorePercent;
    final subtitle = !hasEnrolment
        ? l10n.enrolToUnlock
        : !unlocked
        ? l10n.quizLockedHint
        : best == null
        ? l10n.passMark(course.quiz.passPercent)
        : '${l10n.bestScore(best)} · ${l10n.attemptsCount(progress.attemptCount)}';
    return Card.outlined(
      child: ListTile(
        leading: Icon(unlocked ? Icons.quiz : Icons.lock_outline),
        title: Text(l10n.quizHeader),
        subtitle: Text(subtitle),
        trailing: progress.quizPassed
            ? const Icon(Icons.verified, color: Colors.green)
            : null,
        enabled: unlocked,
        onTap: unlocked ? () => context.push(AppRoutes.quiz(course.id)) : null,
      ),
    );
  }
}
