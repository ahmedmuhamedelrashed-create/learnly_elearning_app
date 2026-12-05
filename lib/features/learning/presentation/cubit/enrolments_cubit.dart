import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/domain/course.dart';
import '../../domain/course_progress.dart';
import '../../domain/enrolment.dart';
import '../../domain/progress_repository.dart';
import '../../domain/quiz_attempt.dart';

part 'enrolments_state.dart';

/// Owns every rule about *changing* a user's learning state. Widgets call
/// intent methods (enrol, complete a lesson); they never build an `Enrolment`.
///
/// Write order is persist-then-emit: the state never shows progress that
/// storage does not have, so a restart cannot lose something the user saw.
class EnrolmentsCubit extends Cubit<EnrolmentsState> {
  EnrolmentsCubit(this._repository, {Map<String, Enrolment> initial = const {}})
    : super(EnrolmentsState(byCourse: initial));

  final ProgressRepository _repository;

  /// Reads storage once at startup, before the first frame.
  static Future<Map<String, Enrolment>> loadInitial(
    ProgressRepository repository,
  ) => repository.loadAll();

  Future<void> enrol(String courseId, {DateTime? now}) async {
    if (state.isEnrolled(courseId)) return;
    await _write(
      Enrolment(courseId: courseId, enrolledAt: now ?? DateTime.now()),
    );
  }

  /// Deletes progress, attempts and rating for the course. Destructive by
  /// design; the UI asks for confirmation first.
  Future<void> unenrol(String courseId) async {
    if (!state.isEnrolled(courseId)) return;
    try {
      await _repository.delete(courseId);
      emit(state.copyWith(byCourse: {...state.byCourse}..remove(courseId)));
    } catch (_) {
      _failed();
    }
  }

  /// Remembers where the user is so "Continue" resumes there.
  Future<void> openLesson(String courseId, String lessonId) async {
    final e = state.of(courseId);
    if (e == null || e.lastLessonId == lessonId) return;
    await _write(e.copyWith(lastLessonId: lessonId));
  }

  Future<void> setLessonCompleted(
    String courseId,
    String lessonId, {
    required bool completed,
  }) async {
    final e = state.of(courseId);
    if (e == null) return;
    await _write(
      completed
          ? e.withLessonCompleted(lessonId)
          : e.withLessonReopened(lessonId),
    );
  }

  /// Returns false (and records nothing) unless the user is enrolled, has
  /// finished every lesson and the write succeeded. The quiz page enforces this too, but the rule
  /// lives here so no other caller can bypass it.
  Future<bool> recordAttempt(Course course, QuizAttempt attempt) async {
    final e = state.of(course.id);
    if (e == null || !ProgressCalculator.compute(course, e).quizUnlocked) {
      return false;
    }
    return _write(e.copyWith(attempts: [...e.attempts, attempt]));
  }

  Future<void> rate(String courseId, int stars) async {
    final e = state.of(courseId);
    if (e == null || stars < 1 || stars > 5) return;
    await _write(e.copyWith(rating: stars));
  }

  /// Returns whether the write reached storage.
  Future<bool> _write(Enrolment next) async {
    try {
      await _repository.save(next);
      emit(state.copyWith(byCourse: {...state.byCourse, next.courseId: next}));
      return true;
    } catch (_) {
      _failed();
      return false;
    }
  }

  void _failed() => emit(state.copyWith(saveFailures: state.saveFailures + 1));
}
