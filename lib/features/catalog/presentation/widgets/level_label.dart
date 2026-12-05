import 'package:flutter/widgets.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../domain/course.dart';

extension CourseLevelLabel on CourseLevel {
  String label(BuildContext context) => switch (this) {
    CourseLevel.beginner => context.l10n.levelBeginner,
    CourseLevel.intermediate => context.l10n.levelIntermediate,
    CourseLevel.advanced => context.l10n.levelAdvanced,
  };
}
