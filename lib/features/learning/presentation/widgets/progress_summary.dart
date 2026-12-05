import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../domain/course_progress.dart';

class ProgressSummary extends StatelessWidget {
  const ProgressSummary({super.key, required this.progress});

  final CourseProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: progress.percent / 100,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 4),
        Text(
          progress.isCompleted
              ? l10n.courseCompleted
              : '${l10n.percentComplete(progress.percent)} · '
                    '${l10n.lessonsProgress(progress.completedLessons, progress.totalLessons)}',
          style: Theme.of(context).textTheme.labelMedium,
        ),
      ],
    );
  }
}
