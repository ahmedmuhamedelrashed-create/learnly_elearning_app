part of 'quiz_cubit.dart';

sealed class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object?> get props => [];
}

/// The user is answering. Answers are held here, in memory only: leaving the
/// page discards them and no attempt is recorded (see docs/04-quiz-scoring-and-attempts.md).
final class QuizInProgress extends QuizState {
  const QuizInProgress({
    this.index = 0,
    this.answers = const {},
    this.submitting = false,
  });

  final int index;

  /// questionId -> selected option index.
  final Map<String, int> answers;
  final bool submitting;

  QuizInProgress copyWith({
    int? index,
    Map<String, int>? answers,
    bool? submitting,
  }) => QuizInProgress(
    index: index ?? this.index,
    answers: answers ?? this.answers,
    submitting: submitting ?? this.submitting,
  );

  @override
  List<Object?> get props => [index, answers, submitting];
}

/// A scored attempt, shown with per-question review.
final class QuizResult extends QuizState {
  const QuizResult(this.attempt, {required this.recorded});

  final QuizAttempt attempt;

  /// False if the attempt was scored but could not be stored (rule violation
  /// or storage failure); the result is still shown.
  final bool recorded;

  @override
  List<Object?> get props => [attempt, recorded];
}
