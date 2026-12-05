import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/l10n_x.dart';
import '../../../catalog/domain/course.dart';
import '../../../catalog/presentation/widgets/course_scope.dart';
import '../../../learning/domain/course_progress.dart';
import '../../../learning/presentation/cubit/enrolments_cubit.dart';
import '../cubit/quiz_cubit.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context) => CourseScope(
    courseId: courseId,
    builder: (context, course) {
      // Route guard for deep links; the cubit enforces the same rule on write.
      final unlocked = context.select<EnrolmentsCubit, bool>(
        (c) =>
            c.state.isEnrolled(course.id) &&
            ProgressCalculator.compute(
              course,
              c.state.of(course.id),
            ).quizUnlocked,
      );
      if (!unlocked) {
        return Scaffold(
          appBar: AppBar(),
          body: Center(child: Text(context.l10n.quizBlocked)),
        );
      }
      return BlocProvider(
        create: (_) => sl<QuizCubit>(param1: course),
        child: _QuizView(course: course),
      );
    },
  );
}

class _QuizView extends StatelessWidget {
  const _QuizView({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.quizHeader)),
      body: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) => switch (state) {
          QuizInProgress() => _Question(course: course, state: state),
          QuizResult() => _Result(course: course, result: state),
        },
      ),
    );
  }
}

class _Question extends StatelessWidget {
  const _Question({required this.course, required this.state});

  final Course course;
  final QuizInProgress state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<QuizCubit>();
    final questions = course.quiz.questions;
    final question = questions[state.index];
    final isLast = state.index == questions.length - 1;
    final allAnswered = state.answers.length == questions.length;
    final selected = state.answers[question.id];
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        LinearProgressIndicator(value: (state.index + 1) / questions.length),
        const SizedBox(height: 8),
        Text(l10n.questionOf(state.index + 1, questions.length)),
        const SizedBox(height: 16),
        Text(
          context.tr(question.prompt),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        for (final (i, option) in question.options.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              color: selected == i ? scheme.primaryContainer : null,
              child: ListTile(
                leading: Icon(
                  selected == i
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                ),
                title: Text(context.tr(option)),
                onTap: () => cubit.select(question.id, i),
              ),
            ),
          ),
        const SizedBox(height: 8),
        Row(
          children: [
            if (state.index > 0)
              TextButton(
                onPressed: () => cubit.goTo(state.index - 1),
                child: Text(l10n.previous),
              ),
            const Spacer(),
            if (!isLast)
              FilledButton(
                onPressed: selected == null
                    ? null
                    : () => cubit.goTo(state.index + 1),
                child: Text(l10n.next),
              )
            else
              FilledButton(
                onPressed: allAnswered && !state.submitting
                    ? cubit.submit
                    : null,
                child: Text(l10n.submit),
              ),
          ],
        ),
        if (isLast && !allAnswered)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.answerAllToSubmit,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}

class _Result extends StatelessWidget {
  const _Result({required this.course, required this.result});

  final Course course;
  final QuizResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final attempt = result.attempt;
    final color = attempt.passed ? Colors.green : theme.colorScheme.error;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Icon(
          attempt.passed ? Icons.verified : Icons.refresh,
          size: 64,
          color: color,
        ),
        const SizedBox(height: 8),
        Text(
          attempt.passed ? l10n.quizPassed : l10n.quizFailed,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(color: color),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.scoreLine(attempt.correct, attempt.total, attempt.scorePercent),
          textAlign: TextAlign.center,
        ),
        Text(
          l10n.passMark(course.quiz.passPercent),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
        if (!result.recorded)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.resultNotSaved,
              textAlign: TextAlign.center,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => context.pop(),
                child: Text(l10n.backToCourse),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: context.read<QuizCubit>().retry,
                child: Text(l10n.tryAgain),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(l10n.reviewHeader, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        for (final q in course.quiz.questions)
          _ReviewTile(question: q, chosen: attempt.answers[q.id]),
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({required this.question, required this.chosen});

  final Question question;
  final int? chosen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final correct = chosen == question.correctIndex;
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  correct ? Icons.check_circle : Icons.cancel,
                  color: correct
                      ? Colors.green
                      : Theme.of(context).colorScheme.error,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(context.tr(question.prompt))),
              ],
            ),
            const SizedBox(height: 8),
            if (!correct && chosen != null)
              Text(
                '${l10n.yourAnswer}: ${context.tr(question.options[chosen!])}',
              ),
            Text(
              '${l10n.correctAnswer}: ${context.tr(question.options[question.correctIndex])}',
            ),
            const SizedBox(height: 4),
            Text(
              context.tr(question.explanation),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
