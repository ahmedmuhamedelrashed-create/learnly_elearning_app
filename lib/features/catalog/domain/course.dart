import 'package:equatable/equatable.dart';

import '../../../core/l10n/localized_text.dart';

enum CourseLevel { beginner, intermediate, advanced }

/// Immutable catalog content. Nothing in here changes when the user learns:
/// all per-user state lives in `Enrolment` (features/learning).
class Course extends Equatable {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.instructor,
    required this.lessons,
    required this.quiz,
    required this.seedRatingAverage,
    required this.seedRatingCount,
  });

  final String id;
  final LocalizedText title;
  final LocalizedText description;
  final LocalizedText category;
  final CourseLevel level;
  final String instructor;
  final List<Lesson> lessons;
  final Quiz quiz;

  /// Community rating that came with the catalog. The user's own rating is
  /// folded in by `RatingSummary`, never written back here.
  final double seedRatingAverage;
  final int seedRatingCount;

  int get totalMinutes => lessons.fold(0, (sum, l) => sum + l.minutes);

  Lesson? lessonById(String lessonId) {
    for (final lesson in lessons) {
      if (lesson.id == lessonId) return lesson;
    }
    return null;
  }

  @override
  List<Object?> get props => [id, title, level, lessons, quiz];
}

class Lesson extends Equatable {
  const Lesson({
    required this.id,
    required this.title,
    required this.body,
    required this.minutes,
  });

  final String id;
  final LocalizedText title;
  final LocalizedText body;
  final int minutes;

  @override
  List<Object?> get props => [id, title, body, minutes];
}

class Quiz extends Equatable {
  const Quiz({required this.questions, this.passPercent = 70});

  final List<Question> questions;

  /// Minimum score (0-100) for an attempt to count as passed.
  final int passPercent;

  @override
  List<Object?> get props => [questions, passPercent];
}

/// Single-choice question. `correctIndex` indexes into `options`.
class Question extends Equatable {
  const Question({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final LocalizedText prompt;
  final List<LocalizedText> options;
  final int correctIndex;
  final LocalizedText explanation;

  @override
  List<Object?> get props => [id, prompt, options, correctIndex];
}
