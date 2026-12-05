// ignore_for_file: prefer_initializing_formals
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/domain/course.dart';
import '../../../learning/domain/quiz_attempt.dart';
import '../../../learning/presentation/cubit/enrolments_cubit.dart';
import '../../domain/quiz_scoring.dart';

part 'quiz_state.dart';

/// Screen-scoped state for one quiz session. Created when the quiz page opens
/// and closed when it leaves; only the *submitted* attempt reaches the
/// app-wide `EnrolmentsCubit`.
class QuizCubit extends Cubit<QuizState> {
  QuizCubit({
    required this.course,
    required EnrolmentsCubit enrolments,
    DateTime Function()? clock,
  }) : _enrolments = enrolments,
       _clock = clock ?? DateTime.now,
       super(const QuizInProgress());

  final Course course;
  final EnrolmentsCubit _enrolments;
  final DateTime Function() _clock;

  Quiz get quiz => course.quiz;

  void select(String questionId, int optionIndex) {
    final s = state;
    if (s is! QuizInProgress || s.submitting) return;
    emit(s.copyWith(answers: {...s.answers, questionId: optionIndex}));
  }

  void goTo(int index) {
    final s = state;
    if (s is! QuizInProgress) return;
    if (index < 0 || index >= quiz.questions.length) return;
    emit(s.copyWith(index: index));
  }

  Future<void> submit() async {
    final s = state;
    if (s is! QuizInProgress || s.submitting) return;
    if (s.answers.length < quiz.questions.length) return;
    emit(s.copyWith(submitting: true));
    final attempt = QuizScoring.score(
      quiz: quiz,
      answers: s.answers,
      at: _clock(),
    );
    final recorded = await _enrolments.recordAttempt(course, attempt);
    emit(QuizResult(attempt, recorded: recorded));
  }

  /// Starts a fresh attempt. Unlimited retakes; best score counts.
  void retry() => emit(const QuizInProgress());
}
