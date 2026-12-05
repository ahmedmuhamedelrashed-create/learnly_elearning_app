import 'package:elearning_app/features/learning/domain/enrolment.dart';
import 'package:elearning_app/features/learning/domain/progress_repository.dart';
import 'package:elearning_app/features/settings/domain/app_settings.dart';
import 'package:elearning_app/features/settings/domain/settings_repository.dart';

class InMemoryProgressRepository implements ProgressRepository {
  final Map<String, Enrolment> store = {};
  bool failWrites = false;

  @override
  Future<Map<String, Enrolment>> loadAll() async => Map.of(store);

  @override
  Future<void> save(Enrolment enrolment) async {
    if (failWrites) throw Exception('disk full');
    store[enrolment.courseId] = enrolment;
  }

  @override
  Future<void> delete(String courseId) async {
    if (failWrites) throw Exception('disk full');
    store.remove(courseId);
  }
}

class InMemorySettingsRepository implements SettingsRepository {
  AppSettings? saved;

  @override
  Future<AppSettings> load() async => saved ?? const AppSettings();

  @override
  Future<void> save(AppSettings settings) async => saved = settings;
}
