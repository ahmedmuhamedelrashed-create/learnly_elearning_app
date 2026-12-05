# Learnly: Flutter e-learning practice app (6 of the series)

Courses and lessons, enrolment, completion percentage, quizzes, ratings, and progress that survives restarts. Offline only: the catalog is a bundled fixture behind a repository interface.

Stack: Flutter 3 + Dart 3, `flutter_bloc` (Cubits), `get_it`, `go_router`, `dio` (remote adapter, not wired), `hive_ce`, Material 3, English + Arabic (in-app switch, RTL/LTR), light/dark/system theme.

## Run

```bash
flutter pub get
flutter gen-l10n        # only if lib/l10n/generated is missing; flutter run also does it
flutter run             # any device; add -d chrome for web
flutter test
flutter analyze
```

Requires Flutter 3.27+ (Dart 3.6+). Developed and verified on Flutter 3.50.1 stable.

**Flutter version note.** On Flutter 3.47+ `package:flutter/material.dart` is marked deprecated in favour of `package:material_ui/material_ui.dart` (same API). This project keeps `flutter/material.dart` so it also builds on older SDKs, and `analysis_options.yaml` silences that one deprecation. To migrate later: add `material_ui`, replace the import in each file, delete the ignore.

## What to read first

1. `docs/02-state-design.md`: why the state is shaped this way (read this before the code).
2. `lib/features/learning/domain/` then `enrolments_cubit.dart`.
3. `lib/features/quiz/presentation/cubit/quiz_cubit.dart`.

| Doc | Covers |
|---|---|
| `docs/01-architecture.md` | layers, folders, dependency rules, routing, localization |
| `docs/02-state-design.md` | which cubit lives where, derived vs stored, sealed states, write order |
| `docs/03-enrolment-and-progress.md` | enrolment rules, completion percentage formula |
| `docs/04-quiz-scoring-and-attempts.md` | scoring, pass rule, attempt rules |
| `docs/05-persistence.md` | Hive layout, when data is saved/read, failure handling |
| `docs/06-data-flow.md` | per-feature flow, remote adapter contract |

## Features and where they live

- Browse + search + category filter: `features/catalog/presentation/pages/browse_page.dart`
- Course detail, enrol/unenrol, lesson list, quiz tile, rating: `.../course_detail_page.dart`
- Lessons with mark complete and resume: `features/learning/presentation/pages/lesson_page.dart`
- My learning (enrolled courses with progress): `.../my_learning_page.dart`
- Quiz and review: `features/quiz/presentation/pages/quiz_page.dart`
- Language and theme: `features/settings/`

## Tests (`test/`)

- `domain/`: progress formula, rating summary, quiz scoring (pure functions)
- `cubit/`: `EnrolmentsCubit` rules and failure handling, `QuizCubit` session flow
- `data/`: Hive round trip across close/reopen, corrupt entry
- `widget/app_flow_test.dart`: browse and search, enrol and complete a lesson, locked quiz, full quiz pass to 100%, Arabic switch to RTL

## Known limits

- No backend: `RemoteCatalogDataSource` compiles but is untested and unwired.
- Quiz: single-choice only, fixed question order, unlimited retakes (reasoning in docs/04).
- No sync of progress between devices.
- Three sample courses (4 lessons, 4 questions each); Arabic content was written for this exercise, review it before shipping.
