// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ليرنلي';

  @override
  String get tabBrowse => 'استعرض';

  @override
  String get tabLearning => 'دوراتي';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get searchHint => 'ابحث عن دورة';

  @override
  String get allCategories => 'الكل';

  @override
  String get loadFailed => 'تعذّر تحميل الدورات.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noResults => 'لا توجد دورات مطابقة لبحثك.';

  @override
  String get levelBeginner => 'مبتدئ';

  @override
  String get levelIntermediate => 'متوسط';

  @override
  String get levelAdvanced => 'متقدم';

  @override
  String minutesShort(int count) {
    return '$count د';
  }

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درسًا',
      few: '$count دروس',
      two: 'درسان',
      one: 'درس واحد',
    );
    return '$_temp0';
  }

  @override
  String instructorBy(String name) {
    return 'بواسطة $name';
  }

  @override
  String get enrol => 'سجّل';

  @override
  String get enrolled => 'مسجّل';

  @override
  String get continueLearning => 'أكمل';

  @override
  String get startCourse => 'ابدأ الدورة';

  @override
  String get unenrol => 'إلغاء التسجيل';

  @override
  String get unenrolTitle => 'إلغاء التسجيل من هذه الدورة؟';

  @override
  String get unenrolBody =>
      'سيتم حذف تقدمك في الدروس ومحاولات الاختبار وتقييمك لهذه الدورة.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get lessonsHeader => 'الدروس';

  @override
  String get quizHeader => 'اختبار الدورة';

  @override
  String get quizLockedHint => 'أكمل جميع الدروس لفتح الاختبار.';

  @override
  String get enrolToUnlock => 'سجّل لتتبع تقدمك وأداء الاختبار.';

  @override
  String get takeQuiz => 'ابدأ الاختبار';

  @override
  String get retakeQuiz => 'أعد الاختبار';

  @override
  String bestScore(int percent) {
    return 'أفضل نتيجة: $percent%';
  }

  @override
  String attemptsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محاولة',
      few: '$count محاولات',
      two: 'محاولتان',
      one: 'محاولة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get markComplete => 'وضع علامة مكتمل';

  @override
  String get markIncomplete => 'إلغاء علامة مكتمل';

  @override
  String get lessonCompleted => 'مكتمل';

  @override
  String percentComplete(int percent) {
    return 'اكتمل $percent%';
  }

  @override
  String lessonsProgress(int done, int total) {
    return '$done من $total دروس';
  }

  @override
  String get courseCompleted => 'اكتملت الدورة';

  @override
  String get rateCourse => 'قيّم هذه الدورة';

  @override
  String get yourRating => 'تقييمك';

  @override
  String ratingSummary(String average, int count) {
    return '$average ($count)';
  }

  @override
  String get emptyLearningTitle => 'لم تسجّل في أي دورة بعد';

  @override
  String get emptyLearningBody =>
      'اختر دورة من قسم استعرض وستظهر هنا مع تقدمك.';

  @override
  String get goBrowse => 'استعرض الدورات';

  @override
  String questionOf(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String get next => 'التالي';

  @override
  String get previous => 'السابق';

  @override
  String get submit => 'إرسال';

  @override
  String get answerAllToSubmit => 'أجب عن جميع الأسئلة للإرسال.';

  @override
  String get quizPassed => 'ناجح';

  @override
  String get quizFailed => 'لم تنجح بعد';

  @override
  String scoreLine(int correct, int total, int percent) {
    return '$correct من $total صحيحة ($percent%)';
  }

  @override
  String passMark(int percent) {
    return 'درجة النجاح: $percent%';
  }

  @override
  String get reviewHeader => 'المراجعة';

  @override
  String get yourAnswer => 'إجابتك';

  @override
  String get correctAnswer => 'الإجابة الصحيحة';

  @override
  String get backToCourse => 'العودة إلى الدورة';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get resultNotSaved => 'تعذّر حفظ هذه المحاولة.';

  @override
  String get saveFailed => 'تعذّر حفظ تقدمك. حاول مرة أخرى.';

  @override
  String get quizBlocked => 'سجّل وأكمل جميع الدروس لأداء هذا الاختبار.';

  @override
  String get courseNotFound => 'الدورة غير موجودة.';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String lessonLabel(int number) {
    return 'الدرس $number';
  }
}
