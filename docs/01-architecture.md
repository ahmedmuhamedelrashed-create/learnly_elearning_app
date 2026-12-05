# 1. Architecture

Feature-first clean architecture. Each feature owns its three layers; layers depend inward only.

```
lib/
  main.dart                      composition root: opens Hive, picks implementations
  app.dart                       MaterialApp.router, locale/theme from SettingsCubit
  core/
    di/injection.dart            get_it wiring (takes interfaces, never concrete data classes)
    router/app_router.dart       go_router config + route path helpers
    router/app_shell.dart        bottom NavigationBar around the 3 tab branches
    theme/app_theme.dart         Material 3 light/dark from one seed
    l10n/localized_text.dart     {en, ar} value type for catalog content
    l10n/l10n_x.dart             context.l10n and context.tr(LocalizedText)
  l10n/app_en.arb, app_ar.arb    UI strings (gen-l10n output in l10n/generated)
  features/
    catalog/    domain: Course, Lesson, Quiz, Question, CatalogRepository
                data:   fixtures, CatalogDataSource (local + Dio), repository impl
                presentation: CatalogCubit, BrowsePage, CourseDetailPage, CourseCard
    learning/   domain: Enrolment, QuizAttempt, CourseProgress, RatingSummary, ProgressRepository
                data:   HiveProgressRepository
                presentation: EnrolmentsCubit, LessonPage, MyLearningPage
    quiz/       domain: QuizScoring
                presentation: QuizCubit, QuizPage
    settings/   domain: AppSettings, SettingsRepository
                data:   HiveSettingsRepository
                presentation: SettingsCubit, SettingsPage
```

## Dependency rules

- `domain` imports Dart/Equatable only (plus `LocalizedText`). No Flutter widgets, Hive or Dio.
- `data` implements domain interfaces. Only `main.dart` knows which implementation is used.
- `presentation` talks to cubits; cubits talk to domain interfaces.
- Cross-feature imports go through `domain` and cubits (the quiz cubit calls `EnrolmentsCubit`; pages use `CourseScope` from catalog). `learning` depends on `catalog`'s entities because progress is meaningless without the course structure; `catalog` never imports `learning` except for the card/detail widgets that display progress, which is a presentation-level dependency only.

## Why these seams

- `CatalogRepository` / `CatalogDataSource`: the fixture and a Dio adapter are interchangeable (see 06).
- `ProgressRepository`: tests use an in-memory fake; production uses Hive. Cubit tests never touch disk.
- `configureDependencies` takes interfaces as arguments, so widget tests build the whole app against fakes in a few lines (`test/widget/app_flow_test.dart`).

## Navigation

`StatefulShellRoute.indexedStack` gives three tabs (Browse, My learning, Settings), each with its own stack. Course routes (`/course/:courseId`, `.../lesson/:lessonId`, `.../quiz`) are top-level, so they cover the tab bar and open the same way from Browse and My learning. Routes carry **ids**, not objects; `CourseScope` resolves the id from `CatalogCubit` and handles loading, failure and unknown id once.

The router is created once in `_AppState`. Rebuilding it on a language switch would reset navigation.

## Localization

Two separate mechanisms on purpose:

- UI chrome: ARB files and `AppLocalizations` (plurals included; Arabic has its own plural forms).
- Catalog content: `LocalizedText{en, ar}` inside the data, because content comes from the catalog, not from the app bundle.

`MaterialApp.locale` is driven by `SettingsCubit`; Flutter derives `Directionality` (RTL for `ar`) from it. No manual direction code exists; layouts use `Row`, `ListTile` and `AlignmentDirectional`-safe widgets, so nothing is mirrored by hand. The one directional icon pair (lesson Previous/Next) swaps automatically because `Icons.arrow_back/forward` are mirrored by Flutter in RTL.
