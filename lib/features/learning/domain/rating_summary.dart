import 'package:equatable/equatable.dart';

import '../../catalog/domain/course.dart';

/// Average shown on cards: catalog rating with the user's own vote folded in.
/// Computed on read; the user's vote is stored only in the enrolment.
class RatingSummary extends Equatable {
  const RatingSummary({required this.average, required this.count});

  factory RatingSummary.of(Course course, int? userRating) {
    final votes = course.seedRatingCount + (userRating == null ? 0 : 1);
    if (votes == 0) return const RatingSummary(average: 0, count: 0);
    final sum =
        course.seedRatingAverage * course.seedRatingCount + (userRating ?? 0);
    return RatingSummary(average: sum / votes, count: votes);
  }

  final double average;
  final int count;

  @override
  List<Object?> get props => [average, count];
}
