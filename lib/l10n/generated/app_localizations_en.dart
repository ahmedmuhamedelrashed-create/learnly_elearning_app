// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Learnly';

  @override
  String get tabBrowse => 'Browse';

  @override
  String get tabLearning => 'My learning';

  @override
  String get tabSettings => 'Settings';

  @override
  String get searchHint => 'Search courses';

  @override
  String get allCategories => 'All';

  @override
  String get loadFailed => 'Could not load courses.';

  @override
  String get retry => 'Retry';

  @override
  String get noResults => 'No courses match your search.';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lessons',
      one: '1 lesson',
    );
    return '$_temp0';
  }

  @override
  String instructorBy(String name) {
    return 'By $name';
  }

  @override
  String get enrol => 'Enrol';

  @override
  String get enrolled => 'Enrolled';

  @override
  String get continueLearning => 'Continue';

  @override
  String get startCourse => 'Start course';

  @override
  String get unenrol => 'Unenrol';

  @override
  String get unenrolTitle => 'Unenrol from this course?';

  @override
  String get unenrolBody =>
      'Your lesson progress, quiz attempts and rating for this course will be deleted.';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get lessonsHeader => 'Lessons';

  @override
  String get quizHeader => 'Course quiz';

  @override
  String get quizLockedHint => 'Finish all lessons to unlock the quiz.';

  @override
  String get enrolToUnlock => 'Enrol to track progress and take the quiz.';

  @override
  String get takeQuiz => 'Take quiz';

  @override
  String get retakeQuiz => 'Retake quiz';

  @override
  String bestScore(int percent) {
    return 'Best score: $percent%';
  }

  @override
  String attemptsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts',
      one: '1 attempt',
    );
    return '$_temp0';
  }

  @override
  String get markComplete => 'Mark as complete';

  @override
  String get markIncomplete => 'Mark as not complete';

  @override
  String get lessonCompleted => 'Completed';

  @override
  String percentComplete(int percent) {
    return '$percent% complete';
  }

  @override
  String lessonsProgress(int done, int total) {
    return '$done of $total lessons';
  }

  @override
  String get courseCompleted => 'Course completed';

  @override
  String get rateCourse => 'Rate this course';

  @override
  String get yourRating => 'Your rating';

  @override
  String ratingSummary(String average, int count) {
    return '$average ($count)';
  }

  @override
  String get emptyLearningTitle => 'You have not enrolled yet';

  @override
  String get emptyLearningBody =>
      'Pick a course from Browse and it will show up here with your progress.';

  @override
  String get goBrowse => 'Browse courses';

  @override
  String questionOf(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get submit => 'Submit';

  @override
  String get answerAllToSubmit => 'Answer every question to submit.';

  @override
  String get quizPassed => 'Passed';

  @override
  String get quizFailed => 'Not passed yet';

  @override
  String scoreLine(int correct, int total, int percent) {
    return '$correct of $total correct ($percent%)';
  }

  @override
  String passMark(int percent) {
    return 'Pass mark: $percent%';
  }

  @override
  String get reviewHeader => 'Review';

  @override
  String get yourAnswer => 'Your answer';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get backToCourse => 'Back to course';

  @override
  String get tryAgain => 'Try again';

  @override
  String get resultNotSaved => 'This attempt could not be saved.';

  @override
  String get saveFailed => 'Could not save your progress. Please try again.';

  @override
  String get quizBlocked => 'Enrol and finish every lesson to take this quiz.';

  @override
  String get courseNotFound => 'Course not found.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String lessonLabel(int number) {
    return 'Lesson $number';
  }
}
