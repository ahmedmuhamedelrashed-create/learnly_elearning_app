# 5. Persistence of progress

## Storage

Hive (`hive_ce`, the maintained fork with the same API) with two `Box<String>` boxes:

| Box | Key | Value |
|---|---|---|
| `enrolments` | `courseId` | `jsonEncode(Enrolment.toJson())` |
| `settings` | `locale`, `themeMode` | plain strings |

Choices:

- **JSON strings, not TypeAdapters.** No codegen step, readable on disk, and migrations are an ordinary `fromJson` change.
- **One entry per course.** A lesson tick rewrites one small entry, and unenrolling is one `delete`.
- **Catalog content is never stored.** Only ids and user facts. The catalog can change without migrating user data (lesson ids that disappear are ignored when computing progress).

## When data is written

Every `EnrolmentsCubit` mutation (enrol, open lesson, complete/un-complete, attempt, rating) saves the changed `Enrolment` immediately, then emits. There is no "save" button and no batching, so killing the app loses nothing the user saw. See `_write` in `enrolments_cubit.dart`.

## When data is read

`main.dart` opens the boxes and loads settings and enrolments **before** `runApp`, then passes them to `configureDependencies`. The first frame already has the right language, theme and progress, so there is no loading state for user data.

## Failure handling

- Write failure: state unchanged, `saveFailures` incremented, snackbar shown (see 02).
- Corrupt entry on load: that entry is deleted and the rest load. One bad record must not block every course. The cost is that the bad course's progress is lost; for a real product, log it.

## Schema changes

Stored JSON has no version field because there is only one shape. When it changes, add `schemaVersion` to the JSON and branch in `Enrolment.fromJson`; adding optional fields with defaults needs no migration.

## Tested

`test/data/hive_progress_repository_test.dart`: write, close, reopen, read back an identical `Enrolment` (including attempts); delete; corrupt entry. `test/cubit/enrolments_cubit_test.dart`: state survives a simulated restart via `loadInitial`.

## Not covered

Syncing across devices. The `ProgressRepository` interface is the place to add a remote implementation; conflict resolution (e.g. union of completed lessons, max rating timestamp) would need design.
