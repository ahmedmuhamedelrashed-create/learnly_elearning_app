import 'package:equatable/equatable.dart';

/// One submitted quiz attempt. `passed` is stored, not recomputed, so a later
/// change of a course's pass mark never rewrites history.
class QuizAttempt extends Equatable {
  const QuizAttempt({
    required this.attemptedAt,
    required this.correct,
    required this.total,
    required this.passed,
    required this.answers,
  });

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
    attemptedAt: DateTime.parse(json['attemptedAt'] as String),
    correct: json['correct'] as int,
    total: json['total'] as int,
    passed: json['passed'] as bool,
    answers: Map<String, int>.from(json['answers'] as Map),
  );

  final DateTime attemptedAt;
  final int correct;
  final int total;
  final bool passed;

  /// questionId -> selected option index.
  final Map<String, int> answers;

  /// Rounded to the nearest integer; 2/3 correct is 67, not 66.
  int get scorePercent => total == 0 ? 0 : (correct * 100 / total).round();

  Map<String, dynamic> toJson() => {
    'attemptedAt': attemptedAt.toIso8601String(),
    'correct': correct,
    'total': total,
    'passed': passed,
    'answers': answers,
  };

  @override
  List<Object?> get props => [attemptedAt, correct, total, passed, answers];
}
