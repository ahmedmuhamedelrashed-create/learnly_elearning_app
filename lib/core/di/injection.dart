import 'package:get_it/get_it.dart';

import '../../features/catalog/domain/catalog_repository.dart';
import '../../features/catalog/domain/course.dart';
import '../../features/catalog/presentation/cubit/catalog_cubit.dart';
import '../../features/learning/domain/enrolment.dart';
import '../../features/learning/domain/progress_repository.dart';
import '../../features/learning/presentation/cubit/enrolments_cubit.dart';
import '../../features/quiz/presentation/cubit/quiz_cubit.dart';
import '../../features/settings/domain/app_settings.dart';
import '../../features/settings/domain/settings_repository.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';

final sl = GetIt.instance;

/// Wires the object graph. Implementations are chosen by the caller
/// (`main.dart` uses Hive + the bundled catalog; tests pass fakes), so this
/// file never imports a concrete data class.
///
/// App-wide cubits are singletons: they must outlive any single screen.
/// `QuizCubit` is a factory: each quiz session gets a fresh one.
Future<void> configureDependencies({
  required CatalogRepository catalog,
  required ProgressRepository progress,
  required SettingsRepository settings,
  required AppSettings initialSettings,
  Map<String, Enrolment> initialEnrolments = const {},
}) async {
  await sl.reset();
  sl
    ..registerSingleton<CatalogRepository>(catalog)
    ..registerSingleton<ProgressRepository>(progress)
    ..registerSingleton<SettingsRepository>(settings)
    ..registerSingleton<SettingsCubit>(SettingsCubit(settings, initialSettings))
    ..registerSingleton<EnrolmentsCubit>(
      EnrolmentsCubit(progress, initial: initialEnrolments),
    )
    ..registerSingleton<CatalogCubit>(CatalogCubit(catalog)..load())
    ..registerFactoryParam<QuizCubit, Course, void>(
      (course, _) =>
          QuizCubit(course: course, enrolments: sl<EnrolmentsCubit>()),
    );
}
