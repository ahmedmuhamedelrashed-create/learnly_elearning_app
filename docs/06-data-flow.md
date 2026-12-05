# 6. Data flow per feature

Notation: `Widget -> Cubit -> Repository -> Storage`, and state flowing back by `BlocBuilder`.

## Startup

```
main -> Hive.initFlutter -> open boxes
     -> settings.load(), EnrolmentsCubit.loadInitial(progress)
     -> configureDependencies(...)  // CatalogCubit.load() starts here
     -> runApp(App)
```

## Browse (catalog)

```
BrowsePage <- CatalogCubit.state (Loading | Failure | Loaded)
CatalogCubit.load -> CatalogRepository.getCourses -> CatalogDataSource.fetchCourses
SearchBar.onChanged -> CatalogCubit.search(q)      // only copies state with new query
ChoiceChip         -> CatalogCubit.selectCategory  // visible list is a getter
CourseCard <- context.select(EnrolmentsCubit.state.of(courseId))  // progress bar + rating
```

Search matches English and Arabic titles regardless of app language.

## Course detail

```
route /course/:id -> CourseScope (CatalogCubit) -> Course
CourseDetailPage <- EnrolmentsCubit.state.of(id) -> ProgressCalculator.compute -> CourseProgress
[Enrol]   -> EnrolmentsCubit.enrol -> ProgressRepository.save -> emit
[Unenrol] -> confirm dialog -> EnrolmentsCubit.unenrol -> delete -> emit
[Stars]   -> EnrolmentsCubit.rate -> save -> emit
quiz tile enabled iff enrolled && progress.quizUnlocked
```

## Lessons

```
LessonPage.initState -> EnrolmentsCubit.openLesson   (resume point)
[Mark complete] -> setLessonCompleted(completed: true/false) -> save -> emit
emit -> detail page, cards and My learning rebuild with new percent
```

## Quiz

```
QuizPage guard (enrolled && quizUnlocked) -> BlocProvider(sl<QuizCubit>(param1: course))
option tap -> QuizCubit.select      Next/Previous -> goTo
Submit -> QuizScoring.score -> EnrolmentsCubit.recordAttempt -> save -> emit
       -> QuizResult(attempt, recorded)
Retry -> QuizInProgress (fresh);  Back -> pop to course detail (now shows best score)
```

## My learning

```
CatalogCubit.state (Loaded) + EnrolmentsCubit.state -> join by courseId,
sorted by enrolledAt desc -> CourseCard list (same card as Browse)
```

## Settings

```
SegmentedButton -> SettingsCubit.setLocale/setThemeMode -> emit (UI now) -> Hive save
App.BlocBuilder<SettingsCubit> -> MaterialApp.locale / themeMode -> RTL/LTR + theme
```

## Remote catalog adapter (documented, not wired)

`RemoteCatalogDataSource` (Dio) implements the same `CatalogDataSource` as the fixture. To use it:

```dart
// main.dart
final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com/v1'));
CatalogRepositoryImpl(RemoteCatalogDataSource(dio))
```

Expected `GET /courses` response:

```json
[{
  "id": "dart-essentials",
  "title": {"en": "...", "ar": "..."},
  "description": {"en": "...", "ar": "..."},
  "category": {"en": "...", "ar": "..."},
  "level": "beginner",                  // beginner | intermediate | advanced
  "instructor": "Lina Haddad",
  "ratingAverage": 4.6, "ratingCount": 128,
  "lessons": [{"id": "...", "minutes": 8,
               "title": {"en": "...", "ar": "..."}, "body": {"en": "...", "ar": "..."}}],
  "quiz": {"passPercent": 70,
           "questions": [{"id": "...", "correctIndex": 1,
                          "prompt": {...}, "options": [{...}], "explanation": {...}}]}
}]
```

Notes if you wire it: lesson and question ids must stay stable (they are stored in enrolments); `CatalogRepositoryImpl` caches the list for the session, so add a refresh path and error mapping (`DioException` to `CatalogFailure`) as needed. Progress stays local unless you add a remote `ProgressRepository`. The adapter itself has no tests because there is no server to run against.
