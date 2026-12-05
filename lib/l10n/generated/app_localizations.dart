import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Learnly'**
  String get appTitle;

  /// No description provided for @tabBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get tabBrowse;

  /// No description provided for @tabLearning.
  ///
  /// In en, this message translates to:
  /// **'My learning'**
  String get tabLearning;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search courses'**
  String get searchHint;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategories;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load courses.'**
  String get loadFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No courses match your search.'**
  String get noResults;

  /// No description provided for @levelBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelBeginner;

  /// No description provided for @levelIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get levelIntermediate;

  /// No description provided for @levelAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get levelAdvanced;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minutesShort(int count);

  /// No description provided for @lessonsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lesson} other{{count} lessons}}'**
  String lessonsCount(int count);

  /// No description provided for @instructorBy.
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String instructorBy(String name);

  /// No description provided for @enrol.
  ///
  /// In en, this message translates to:
  /// **'Enrol'**
  String get enrol;

  /// No description provided for @enrolled.
  ///
  /// In en, this message translates to:
  /// **'Enrolled'**
  String get enrolled;

  /// No description provided for @continueLearning.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLearning;

  /// No description provided for @startCourse.
  ///
  /// In en, this message translates to:
  /// **'Start course'**
  String get startCourse;

  /// No description provided for @unenrol.
  ///
  /// In en, this message translates to:
  /// **'Unenrol'**
  String get unenrol;

  /// No description provided for @unenrolTitle.
  ///
  /// In en, this message translates to:
  /// **'Unenrol from this course?'**
  String get unenrolTitle;

  /// No description provided for @unenrolBody.
  ///
  /// In en, this message translates to:
  /// **'Your lesson progress, quiz attempts and rating for this course will be deleted.'**
  String get unenrolBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @lessonsHeader.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get lessonsHeader;

  /// No description provided for @quizHeader.
  ///
  /// In en, this message translates to:
  /// **'Course quiz'**
  String get quizHeader;

  /// No description provided for @quizLockedHint.
  ///
  /// In en, this message translates to:
  /// **'Finish all lessons to unlock the quiz.'**
  String get quizLockedHint;

  /// No description provided for @enrolToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Enrol to track progress and take the quiz.'**
  String get enrolToUnlock;

  /// No description provided for @takeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Take quiz'**
  String get takeQuiz;

  /// No description provided for @retakeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Retake quiz'**
  String get retakeQuiz;

  /// No description provided for @bestScore.
  ///
  /// In en, this message translates to:
  /// **'Best score: {percent}%'**
  String bestScore(int percent);

  /// No description provided for @attemptsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 attempt} other{{count} attempts}}'**
  String attemptsCount(int count);

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as complete'**
  String get markComplete;

  /// No description provided for @markIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as not complete'**
  String get markIncomplete;

  /// No description provided for @lessonCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get lessonCompleted;

  /// No description provided for @percentComplete.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String percentComplete(int percent);

  /// No description provided for @lessonsProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} lessons'**
  String lessonsProgress(int done, int total);

  /// No description provided for @courseCompleted.
  ///
  /// In en, this message translates to:
  /// **'Course completed'**
  String get courseCompleted;

  /// No description provided for @rateCourse.
  ///
  /// In en, this message translates to:
  /// **'Rate this course'**
  String get rateCourse;

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get yourRating;

  /// No description provided for @ratingSummary.
  ///
  /// In en, this message translates to:
  /// **'{average} ({count})'**
  String ratingSummary(String average, int count);

  /// No description provided for @emptyLearningTitle.
  ///
  /// In en, this message translates to:
  /// **'You have not enrolled yet'**
  String get emptyLearningTitle;

  /// No description provided for @emptyLearningBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a course from Browse and it will show up here with your progress.'**
  String get emptyLearningBody;

  /// No description provided for @goBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse courses'**
  String get goBrowse;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(int current, int total);

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @answerAllToSubmit.
  ///
  /// In en, this message translates to:
  /// **'Answer every question to submit.'**
  String get answerAllToSubmit;

  /// No description provided for @quizPassed.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get quizPassed;

  /// No description provided for @quizFailed.
  ///
  /// In en, this message translates to:
  /// **'Not passed yet'**
  String get quizFailed;

  /// No description provided for @scoreLine.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} correct ({percent}%)'**
  String scoreLine(int correct, int total, int percent);

  /// No description provided for @passMark.
  ///
  /// In en, this message translates to:
  /// **'Pass mark: {percent}%'**
  String passMark(int percent);

  /// No description provided for @reviewHeader.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewHeader;

  /// No description provided for @yourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get yourAnswer;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @backToCourse.
  ///
  /// In en, this message translates to:
  /// **'Back to course'**
  String get backToCourse;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @resultNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This attempt could not be saved.'**
  String get resultNotSaved;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your progress. Please try again.'**
  String get saveFailed;

  /// No description provided for @quizBlocked.
  ///
  /// In en, this message translates to:
  /// **'Enrol and finish every lesson to take this quiz.'**
  String get quizBlocked;

  /// No description provided for @courseNotFound.
  ///
  /// In en, this message translates to:
  /// **'Course not found.'**
  String get courseNotFound;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @lessonLabel.
  ///
  /// In en, this message translates to:
  /// **'Lesson {number}'**
  String lessonLabel(int number);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
