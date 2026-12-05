import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'app.dart';
import 'core/di/injection.dart';
import 'features/catalog/data/catalog_repository_impl.dart';
import 'features/catalog/data/local_catalog_data_source.dart';
import 'features/learning/data/hive_progress_repository.dart';
import 'features/learning/presentation/cubit/enrolments_cubit.dart';
import 'features/settings/data/hive_settings_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  final progress = HiveProgressRepository(
    await Hive.openBox<String>(HiveProgressRepository.boxName),
  );
  final settings = HiveSettingsRepository(
    await Hive.openBox<String>(HiveSettingsRepository.boxName),
  );

  // Storage is read before the first frame, so the app never flashes the
  // wrong language, theme or empty progress.
  await configureDependencies(
    catalog: CatalogRepositoryImpl(LocalCatalogDataSource()),
    progress: progress,
    settings: settings,
    initialSettings: await settings.load(),
    initialEnrolments: await EnrolmentsCubit.loadInitial(progress),
  );
  runApp(const App());
}
