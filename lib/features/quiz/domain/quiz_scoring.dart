import '../../catalog/domain/course.dart';
import '../../learning/domain/quiz_attempt.dart';

abstract final class QuizScoring {
  /// Builds the attempt record for a *complete* answer sheet.
  /// Throws if any question is unanswered: the UI disables Submit until every
  /// question has an answer, and this guards the rule at the domain level.
  static QuizAttempt score({
    required Quiz quiz,
    required Map<String, int> answers,
    required DateTime at,
  }) {
    final unanswered = quiz.questions
        .where((q) => !answers.containsKey(q.id))
        .length;
    if (unanswered > 0) {
      throw StateError('$unanswered question(s) unanswered');
    }
    final correct = quiz.questions
        .where((q) => answers[q.id] == q.correctIndex)
        .length;
    final percent = quiz.questions.isEmpty
        ? 0
        : (correct * 100 / quiz.questions.length).round();
    return QuizAttempt(
      attemptedAt: at,
      correct: correct,
      total: quiz.questions.length,
      passed: percent >= quiz.passPercent,
      answers: Map.unmodifiable({
        for (final q in quiz.questions) q.id: answers[q.id]!,
      }),
    );
  }
}
