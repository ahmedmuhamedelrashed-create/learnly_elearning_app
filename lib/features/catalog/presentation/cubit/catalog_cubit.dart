import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/localized_text.dart';
import '../../domain/catalog_repository.dart';
import '../../domain/course.dart';

part 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit(this._repository) : super(const CatalogLoading());

  final CatalogRepository _repository;

  Future<void> load() async {
    emit(const CatalogLoading());
    try {
      emit(CatalogLoaded(courses: await _repository.getCourses()));
    } catch (_) {
      emit(const CatalogFailure());
    }
  }

  void search(String query) {
    final s = state;
    if (s is CatalogLoaded) emit(s.copyWith(query: query));
  }

  /// Passing null clears the filter.
  void selectCategory(String? categoryEn) {
    final s = state;
    if (s is CatalogLoaded) emit(s.copyWith(category: categoryEn));
  }
}
