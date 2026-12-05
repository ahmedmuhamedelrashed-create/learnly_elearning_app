import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';

import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

class HiveSettingsRepository implements SettingsRepository {
  HiveSettingsRepository(this._box);

  static const boxName = 'settings';

  final Box<String> _box;

  @override
  Future<AppSettings> load() async {
    final code = _box.get('locale') ?? 'en';
    final mode =
        ThemeMode.values.asNameMap()[_box.get('themeMode')] ?? ThemeMode.system;
    return AppSettings(
      locale: Locale(code == 'ar' ? 'ar' : 'en'),
      themeMode: mode,
    );
  }

  @override
  Future<void> save(AppSettings settings) async {
    await _box.put('locale', settings.locale.languageCode);
    await _box.put('themeMode', settings.themeMode.name);
  }
}
