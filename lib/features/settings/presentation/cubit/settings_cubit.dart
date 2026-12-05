import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/app_settings.dart';
import '../../domain/settings_repository.dart';

/// Loaded before `runApp`, so the first frame already has the right language
/// and theme and the state needs no loading variant.
class SettingsCubit extends Cubit<AppSettings> {
  SettingsCubit(this._repository, AppSettings initial) : super(initial);

  final SettingsRepository _repository;

  Future<void> setLocale(Locale locale) =>
      _update(state.copyWith(locale: locale));

  Future<void> setThemeMode(ThemeMode mode) =>
      _update(state.copyWith(themeMode: mode));

  Future<void> _update(AppSettings next) async {
    emit(next); // UI first: switching language should feel instant
    await _repository.save(next);
  }
}
