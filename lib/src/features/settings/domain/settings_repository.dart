import 'app_locals.dart';
import 'app_theme_mode.dart';

abstract class ISettingsRepository {
  Future<void> saveIsFirstStart(bool isFirstStart);
  Future<bool> getIsFirstStart();

  Future<void> saveLocale(AppLocal locale);
  Future<AppLocal> getLocale();

  Future<void> saveThemeMode(AppThemeMode themeMode);
  Future<AppThemeMode> getThemeMode();
}

