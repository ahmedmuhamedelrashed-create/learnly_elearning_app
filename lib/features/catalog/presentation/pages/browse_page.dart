import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/l10n_x.dart';
import '../../../../core/router/app_router.dart';
import '../cubit/catalog_cubit.dart';
import '../widgets/course_card.dart';

class BrowsePage extends StatelessWidget {
  const BrowsePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: BlocBuilder<CatalogCubit, CatalogState>(
        builder: (context, state) => switch (state) {
          CatalogLoading() => const Center(child: CircularProgressIndicator()),
          CatalogFailure() => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.loadFailed),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: context.read<CatalogCubit>().load,
                  child: Text(l10n.retry),
                ),
              ],
            ),
          ),
          CatalogLoaded() => _Loaded(state: state),
        },
      ),
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({required this.state});

  final CatalogLoaded state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<CatalogCubit>();
    final courses = state.visible;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SearchBar(
          hintText: l10n.searchHint,
          leading: const Icon(Icons.search),
          onChanged: cubit.search,
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: Text(l10n.allCategories),
                selected: state.category == null,
                onSelected: (_) => cubit.selectCategory(null),
              ),
              for (final category in state.categories) ...[
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text(context.tr(category)),
                  selected: state.category == category.en,
                  onSelected: (_) => cubit.selectCategory(category.en),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (courses.isEmpty)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Center(child: Text(l10n.noResults)),
          ),
        for (final course in courses) ...[
          CourseCard(
            course: course,
            onTap: () => context.push(AppRoutes.course(course.id)),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
