import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../domain/course.dart';
import '../cubit/catalog_cubit.dart';

/// Resolves a course id from the route into a `Course`, handling the three
/// non-happy cases (loading, catalog failure, unknown id) once for every
/// course screen. Needed because routes carry ids, not objects: deep links
/// and restored navigation have no object to pass.
class CourseScope extends StatelessWidget {
  const CourseScope({super.key, required this.courseId, required this.builder});

  final String courseId;
  final Widget Function(BuildContext context, Course course) builder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogCubit, CatalogState>(
      builder: (context, state) => switch (state) {
        CatalogLoading() => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        CatalogFailure() => Scaffold(
          appBar: AppBar(),
          body: Center(child: Text(context.l10n.loadFailed)),
        ),
        CatalogLoaded(:final courses) => _find(context, courses),
      },
    );
  }

  Widget _find(BuildContext context, List<Course> courses) {
    for (final c in courses) {
      if (c.id == courseId) return builder(context, c);
    }
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(context.l10n.courseNotFound)),
    );
  }
}
