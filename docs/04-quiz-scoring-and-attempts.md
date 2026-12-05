# 4. Quiz scoring and attempt rules

## Question model

Single-choice. `Question.correctIndex` indexes `options`. Each question has an `explanation` shown in the review. The pass mark is per quiz (`Quiz.passPercent`, default 70).

## Scoring (`QuizScoring.score`, pure)

```
correct = questions where answers[q.id] == q.correctIndex
percent = round(correct * 100 / total)
passed  = percent >= passPercent        // inclusive
```

Examples with 4 questions: 4 correct 100 pass, 3 correct 75 pass, 2 correct 50 fail. With 10 questions, 7 correct is 70 and passes (inclusive mark, tested).

An incomplete answer sheet throws `StateError`. The UI keeps Submit disabled until every question has an answer; the domain function enforces it independently.

## Attempt rules

1. **Unlock**: enrolled and every lesson completed. Enforced in `EnrolmentsCubit.recordAttempt` (returns false and records nothing otherwise); `QuizPage` mirrors it as a route guard, and the course screen shows the quiz tile locked with the reason.
2. **Unlimited retakes.** A quiz is practice, not an exam; capping attempts would only lock learners out with no way to reset offline.
3. **Best score counts, pass is sticky.** `quizPassed` is true if any attempt passed. A later worse attempt never un-passes the course.
4. **Only submitted attempts are recorded.** Answers live in `QuizCubit` memory; leaving mid-quiz discards them and records nothing (tested).
5. **Attempts are immutable history.** `QuizAttempt.passed` is stored with the attempt, so changing a pass mark later does not rewrite old results. Answers are stored too, so the review can be re-rendered.
6. **Same questions, same order every attempt.** No shuffling: the focus is the state model, and determinism keeps tests exact. Shuffling would belong in `QuizCubit` (seeded by attempt number), not in scoring.

## Quiz session state

```
QuizInProgress{ index, answers: Map<questionId, optionIndex>, submitting }
   --submit()--> QuizResult{ attempt, recorded }
QuizResult --retry()--> QuizInProgress (fresh)
```

`submit` sets `submitting` first so a double tap cannot record two attempts. If scoring succeeds but the write fails, the user still sees the result with `recorded: false` and a "could not be saved" notice, and the global snackbar fires; the attempt is not counted toward progress.

Passing the quiz is what takes a course from 80% to 100%; see 03.
