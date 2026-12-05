part of 'catalog_cubit.dart';

sealed class CatalogState extends Equatable {
  const CatalogState();

  @override
  List<Object?> get props => [];
}

final class CatalogLoading extends CatalogState {
  const CatalogLoading();
}

final class CatalogFailure extends CatalogState {
  const CatalogFailure();
}

final class CatalogLoaded extends CatalogState {
  const CatalogLoaded({required this.courses, this.query = '', this.category});

  /// The full catalog. Filtering happens in `visible`, so clearing a filter
  /// never needs another repository call.
  final List<Course> courses;
  final String query;

  /// English category name used as the filter key (null = all).
  final String? category;

  List<LocalizedText> get categories {
    final seen = <String>{};
    return [
      for (final c in courses)
        if (seen.add(c.category.en)) c.category,
    ];
  }

  /// Search matches either language, so an Arabic user can find a course by
  /// its English name and vice versa.
  List<Course> get visible {
    final q = query.trim().toLowerCase();
    return courses.where((c) {
      final inCategory = category == null || c.category.en == category;
      final matches =
          q.isEmpty ||
          c.title.en.toLowerCase().contains(q) ||
          c.title.ar.contains(q);
      return inCategory && matches;
    }).toList();
  }

  CatalogLoaded copyWith({String? query, Object? category = _keep}) =>
      CatalogLoaded(
        courses: courses,
        query: query ?? this.query,
        category: identical(category, _keep)
            ? this.category
            : category as String?,
      );

  static const Object _keep = Object();

  @override
  List<Object?> get props => [courses, query, category];
}
