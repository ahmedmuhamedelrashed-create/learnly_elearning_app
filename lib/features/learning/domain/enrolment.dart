import 'package:equatable/equatable.dart';

import 'quiz_attempt.dart';

/// Everything the app remembers about one user in one course. This is the
/// only persisted learning state; percentages and "next lesson" are derived
/// from it (see `ProgressCalculator`).
class Enrolment extends Equatable {
  const Enrolment({
    required this.courseId,
    required this.enrolledAt,
    this.completedLessonIds = const [],
    this.lastLessonId,
    this.attempts = const [],
    this.rating,
  });

  factory Enrolment.fromJson(Map<String, dynamic> json) => Enrolment(
    courseId: json['courseId'] as String,
    enrolledAt: DateTime.parse(json['enrolledAt'] as String),
    completedLessonIds: List<String>.from(json['completedLessonIds'] as List),
    lastLessonId: json['lastLessonId'] as String?,
    attempts: (json['attempts'] as List)
        .map((a) => QuizAttempt.fromJson(Map<String, dynamic>.from(a as Map)))
        .toList(),
    rating: json['rating'] as int?,
  );

  final String courseId;
  final DateTime enrolledAt;

  /// Kept as a list (insertion order = completion order) but treated as a set:
  /// `withLessonCompleted` never adds duplicates.
  final List<String> completedLessonIds;

  /// Where "Continue" resumes. Set when a lesson is opened or completed.
  final String? lastLessonId;
  final List<QuizAttempt> attempts;

  /// 1-5 stars, or null if the user has not rated.
  final int? rating;

  bool isLessonCompleted(String lessonId) =>
      completedLessonIds.contains(lessonId);

  Enrolment withLessonCompleted(String lessonId) => isLessonCompleted(lessonId)
      ? copyWith(lastLessonId: lessonId)
      : copyWith(
          completedLessonIds: [...completedLessonIds, lessonId],
          lastLessonId: lessonId,
        );

  Enrolment withLessonReopened(String lessonId) => copyWith(
    completedLessonIds: completedLessonIds
        .where((id) => id != lessonId)
        .toList(),
    lastLessonId: lessonId,
  );

  Enrolment copyWith({
    List<String>? completedLessonIds,
    String? lastLessonId,
    List<QuizAttempt>? attempts,
    int? rating,
  }) => Enrolment(
    courseId: courseId,
    enrolledAt: enrolledAt,
    completedLessonIds: completedLessonIds ?? this.completedLessonIds,
    lastLessonId: lastLessonId ?? this.lastLessonId,
    attempts: attempts ?? this.attempts,
    rating: rating ?? this.rating,
  );

  Map<String, dynamic> toJson() => {
    'courseId': courseId,
    'enrolledAt': enrolledAt.toIso8601String(),
    'completedLessonIds': completedLessonIds,
    'lastLessonId': lastLessonId,
    'attempts': attempts.map((a) => a.toJson()).toList(),
    'rating': rating,
  };

  @override
  List<Object?> get props => [
    courseId,
    enrolledAt,
    completedLessonIds,
    lastLessonId,
    attempts,
    rating,
  ];
}
