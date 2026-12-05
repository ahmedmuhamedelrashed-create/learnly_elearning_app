part of 'enrolments_cubit.dart';

/// All of the user's enrolments, keyed by course id. One app-wide state shared
/// by every screen: browse cards, course detail, lessons, quiz and the
/// "My learning" tab all read the same map, so they cannot disagree.
class EnrolmentsState extends Equatable {
  const EnrolmentsState({this.byCourse = const {}, this.saveFailures = 0});

  final Map<String, Enrolment> byCourse;

  /// Incremented each time a write to storage fails. A counter (not a bool)
  /// so two consecutive failures are two distinct states and the UI listener
  /// fires twice.
  final int saveFailures;

  Enrolment? of(String courseId) => byCourse[courseId];

  bool isEnrolled(String courseId) => byCourse.containsKey(courseId);

  EnrolmentsState copyWith({
    Map<String, Enrolment>? byCourse,
    int? saveFailures,
  }) => EnrolmentsState(
    byCourse: byCourse ?? this.byCourse,
    saveFailures: saveFailures ?? this.saveFailures,
  );

  @override
  List<Object?> get props => [byCourse, saveFailures];
}
