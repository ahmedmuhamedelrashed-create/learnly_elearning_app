# 2. Why the state is shaped this way

## The core decision: one app-wide enrolment map, derived progress

There are four cubits. Each exists for a different lifetime:

| Cubit | Lifetime | State | Why it lives there |
|---|---|---|---|
| `SettingsCubit` | app | `AppSettings` | Language and theme affect `MaterialApp`. |
| `CatalogCubit` | app | sealed `CatalogLoading / CatalogFailure / CatalogLoaded` | Catalog is read by Browse, My learning and every course route. Loaded once. |
| `EnrolmentsCubit` | app | `EnrolmentsState{byCourse, saveFailures}` | Browse cards, course detail, lessons, quiz and My learning must always agree about progress. One owner makes disagreement impossible. |
| `QuizCubit` | one quiz session | sealed `QuizInProgress / QuizResult` | Half-answered quiz is screen state. Only a submitted attempt is promoted to app state. |

Rule of thumb used: **state lives at the narrowest scope that contains every reader, and no narrower.**

## Store facts, derive numbers

`Enrolment` stores: which lessons are completed, the last lesson opened, the attempts, the rating. It does **not** store a percentage. `ProgressCalculator.compute(course, enrolment)` returns `CourseProgress` (percent, next lesson, quiz unlocked, best score) every time it is needed.

Reasons:

1. Two copies of the truth (a list of lessons and a percent) drift apart. Un-completing a lesson, a catalog change or a bug would leave them inconsistent.
2. The function is pure, so the interesting logic is tested without a widget or a cubit (`test/domain/progress_calculator_test.dart`).
3. Computing is cheap: a handful of list scans per card.

The same applies to the displayed rating: `RatingSummary.of(course, userRating)` folds the user's vote into the catalog's average on read. The catalog object is never mutated.

## Sealed states where the screen has modes, a plain class where it has data

`CatalogState` and `QuizState` are sealed because the screen is in exactly one mode and the UI uses an exhaustive `switch`; adding a mode is a compile error everywhere it matters. `EnrolmentsState` is a plain class: it has no loading/failure modes (storage is read before `runApp`), only data.

Filtering state (`query`, `category`) sits inside `CatalogLoaded` next to the full list. The visible list is a getter. Clearing a filter does not re-fetch, and the filter cannot exist while loading.

## Immutability and equality

All states and entities extend `Equatable`; collections are replaced, never mutated (`{...map, id: next}`, `[...list, x]`). Bloc drops an emission equal to the current state, so mutating in place would silently produce no rebuild.

## Intent methods, not setters

Widgets call `enrol`, `setLessonCompleted`, `recordAttempt`, `rate`. They never construct an `Enrolment`. Every rule (enrolled first, quiz needs all lessons, rating 1-5) lives in `EnrolmentsCubit`, so no screen can bypass it. `QuizPage` also checks the same rule as a route guard for deep links; the cubit is the one that actually enforces it.

## Write order and failure

`_write` persists first, then emits. The UI never shows progress storage does not have. On failure the state is unchanged and `saveFailures` increments; `App` listens to that counter and shows a snackbar. It is a counter, not a bool, so two failures in a row are two different states and notify twice.

`SettingsCubit` does the opposite (emit, then save) because a failed preference write is harmless and the switch should feel instant.

## Fine-grained rebuilds

`CourseCard` uses `context.select` on its own enrolment; `CourseDetailPage` uses `BlocSelector<…, bool>` for the unenrol menu so the app bar does not rebuild on every lesson tick.

## What was deliberately not done

No event classes (Bloc) because nothing here needs event transformers or traceability; Cubits are enough. No repository streams: the cubit is the single writer, so it already knows when state changes. No per-course cubit: a map in one cubit is simpler and cross-course screens (My learning) need all of it anyway.
