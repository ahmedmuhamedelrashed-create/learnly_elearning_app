import 'package:elearning_app/features/catalog/data/course_fixtures.dart';
import 'package:elearning_app/features/quiz/domain/quiz_scoring.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:elearning_app/features/catalog/domain/course.dart';
import 'package:elearning_app/features/learning/domain/quiz_attempt.dart';

abstract final class QuizAttemptJson {
  static QuizAttempt roundTrip(QuizAttempt a) =>
      QuizAttempt.fromJson(a.toJson());
}

void main() {
  final quiz = courseFixtures.first.quiz; // 4 questions, pass mark 70
  final at = DateTime(2026, 1, 1);

  Map<String, int> answers(int correctCount) => {
    for (final (i, q) in quiz.questions.indexed)
      q.id: i < correctCount
          ? q.correctIndex
          : (q.correctIndex + 1) % q.options.length,
  };

  test('all correct is 100 and passed', () {
    final a = QuizScoring.score(quiz: quiz, answers: answers(4), at: at);
    expect((a.correct, a.scorePercent, a.passed), (4, 100, true));
  });

  test('3 of 4 is 75, above the 70 pass mark', () {
    final a = QuizScoring.score(quiz: quiz, answers: answers(3), at: at);
    expect((a.scorePercent, a.passed), (75, true));
  });

  test('2 of 4 is 50 and not passed', () {
    final a = QuizScoring.score(quiz: quiz, answers: answers(2), at: at);
    expect((a.scorePercent, a.passed), (50, false));
  });

  test('pass mark is inclusive', () {
    const q = Quiz(questions: [], passPercent: 70);
    expect(q.passPercent, 70);
    final tenQuestions = Quiz(
      questions: [
        for (var i = 0; i < 10; i++)
          Question(
            id: 'q$i',
            prompt: courseFixtures.first.title,
            options: [courseFixtures.first.title, courseFixtures.first.title],
            correctIndex: 0,
            explanation: courseFixtures.first.title,
          ),
      ],
    );
    final a = QuizScoring.score(
      quiz: tenQuestions,
      answers: {for (var i = 0; i < 10; i++) 'q$i': i < 7 ? 0 : 1},
      at: at,
    );
    expect((a.scorePercent, a.passed), (70, true));
  });

  test('unanswered questions are rejected', () {
    expect(
      () => QuizScoring.score(
        quiz: quiz,
        answers: {quiz.questions.first.id: 0},
        at: at,
      ),
      throwsStateError,
    );
  });

  test('attempt survives a JSON round trip', () {
    final a = QuizScoring.score(quiz: quiz, answers: answers(3), at: at);
    expect(QuizAttemptJson.roundTrip(a), a);
  });
}
