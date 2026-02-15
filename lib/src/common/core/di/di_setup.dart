import '../config/app_config.dart';
import 'di_container.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bloc/bloc.dart';

import '../../storage/app_preferences_storage.dart';
import 'api_setups.dart';
import '../../logging/analytics.dart';
import '../../logging/app_bloc_observer.dart';
import '../../logging/app_logger.dart';
import '../../logging/logger.dart';
import '../../../features/settings/data/settings_repository.dart';
import '../../../features/settings/domain/settings_repository.dart';

Future<DiContainer> diSetup(AppConfig appConfig) async {
  final container = DiContainer(recreate: true);

  // Keep core config accessible through DI for the rest of the app.
  container.registerSingleton<AppConfig>(appConfig);

  final prefs = await SharedPreferences.getInstance();
  container.registerSingleton<SharedPreferences>(prefs);

  final appLogger = AppLogger();
  container.registerSingleton<ILogger>(appLogger);
  container.registerSingleton<IAnalytics>(appLogger);

  // Global BLoC logging uses the DI-managed logger.
  Bloc.observer = AppBlocObserver(logger: container.resolve<ILogger>());

  container.registerLazySingleton<AppPreferencesStorage>(
    (r) => SharedPreferencesStorage(
      preferences: r.resolve<SharedPreferences>(),
    ),
  );

  container.registerLazySingleton<ISettingsRepository>(
    (r) => SettingsRepositoryImpl(
      storage: r.resolve<AppPreferencesStorage>(),
    ),
  );

  await apiSetups(container);

  return container;
}
