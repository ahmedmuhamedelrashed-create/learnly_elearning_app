import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../../learning/domain/course_progress.dart';
import '../../../learning/domain/enrolment.dart';
import '../../../learning/domain/rating_summary.dart';
import '../../../learning/presentation/cubit/enrolments_cubit.dart';
import '../../../learning/presentation/widgets/progress_summary.dart';
import '../../domain/course.dart';
import 'level_label.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course, required this.onTap});

  final Course course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    // Rebuild only this card when *its* enrolment changes.
    final enrolment = context.select<EnrolmentsCubit, Enrolment?>(
      (c) => c.state.of(course.id),
    );
    final progress = enrolment == null
        ? null
        : ProgressCalculator.compute(course, enrolment);
    final rating = RatingSummary.of(course, enrolment?.rating);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(course.category),
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: 4),
              Text(
                context.tr(course.title),
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(course.level.label(context)),
                  Text(l10n.lessonsCount(course.lessons.length)),
                  Text(l10n.minutesShort(course.totalMinutes)),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.amber.shade700),
                      const SizedBox(width: 2),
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
              if (progress != null) ...[
                const SizedBox(height: 12),
                ProgressSummary(progress: progress),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
