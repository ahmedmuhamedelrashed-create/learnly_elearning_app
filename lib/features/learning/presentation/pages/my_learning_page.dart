import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../../../core/router/app_router.dart';
import '../../../catalog/domain/course.dart';
import '../../../catalog/presentation/cubit/catalog_cubit.dart';
import '../../../catalog/presentation/widgets/course_card.dart';
import '../cubit/enrolments_cubit.dart';

class MyLearningPage extends StatelessWidget {
  const MyLearningPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabLearning)),
      body: BlocBuilder<CatalogCubit, CatalogState>(
        builder: (context, catalog) {
          if (catalog is! CatalogLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          return BlocBuilder<EnrolmentsCubit, EnrolmentsState>(
            builder: (context, state) {
              // Join of two states: catalog content + user enrolments.
              // Enrolments whose course left the catalog are skipped, not
              // deleted, so they return if the course comes back.
              final enrolled =
                  <Course>[
                    for (final c in catalog.courses)
                      if (state.isEnrolled(c.id)) c,
                  ]..sort(
                    (a, b) => state
                        .of(b.id)!
                        .enrolledAt
                        .compareTo(state.of(a.id)!.enrolledAt),
                  );
              if (enrolled.isEmpty) return const _Empty();
              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: enrolled.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, i) => CourseCard(
                  course: enrolled[i],
                  onTap: () => context.push(AppRoutes.course(enrolled[i].id)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.school_outlined, size: 64),
            const SizedBox(height: 16),
            Text(
              l10n.emptyLearningTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(l10n.emptyLearningBody, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go(AppRoutes.browse),
              child: Text(l10n.goBrowse),
            ),
          ],
        ),
      ),
    );
  }
}
