# 3. Enrolment and progress model

## Entities

```
Enrolment                              CourseProgress (derived, not stored)
  courseId                               completedLessons / totalLessons
  enrolledAt                             quizPassed, bestScorePercent, attemptCount
  completedLessonIds (ordered, no dups)  nextLessonId
  lastLessonId                           percent, isCompleted, quizUnlocked
  attempts: List<QuizAttempt>
  rating: int? (1-5)
```

Primary key is `courseId` (a stable string such as `dart-essentials`). It is persisted, so **never rename a catalog id**; an orphaned enrolment is skipped by My learning but not deleted (it returns if the id comes back).

## Rules

- Enrolment is free, instant and idempotent (`enrol` twice keeps the first `enrolledAt`).
- Lessons can be read without enrolling (preview). Completing a lesson, taking the quiz and rating require enrolment.
- Lessons may be done in any order. "Continue" goes to the first uncompleted lesson, or to the quiz when all are done.
- A lesson can be un-completed. That lowers progress and re-locks the quiz if it was unlocked. Attempts already recorded are kept.
- Unenrolling deletes the enrolment (lessons, attempts, rating) after a confirmation dialog. There is no soft delete; the dialog says so.
- Rating: 1-5 stars, editable, enrolled users only. Shown average = (catalog average x catalog count + your vote) / (count + 1).

## Completion percentage

The quiz counts as one unit of work:

```
units   = lessons + 1
done    = completedLessons + (quizPassed ? 1 : 0)
percent = floor(done * 100 / units)
```

With 4 lessons: 0, 20, 40, 60, 80 after each lesson, and 100 only after the quiz is passed. Floor (not round) guarantees 100 means finished: 5 of 6 units is 83, never 100. A failed attempt adds nothing.

Lesson ids no longer present in the catalog are ignored when counting, so a catalog update cannot push a user past 100%.

`isCompleted` is `done == units`. There is no separate "completed" flag to keep in sync.

## Resume point

`lastLessonId` is written when a lesson page opens (`openLesson`) and when one is completed. It only decides the label ("Start course" vs "Continue"); the destination comes from `nextLessonId`.
