import '../../../common/storage/app_preferences_storage.dart';

import '../domain/app_locals.dart';
import '../domain/app_theme_mode.dart';
import '../domain/settings_repository.dart';

const String _localeKey = 'settings.locale';
const String _isFirstStartKey = 'settings.is_first_start';
const String _themeModeKey = 'settings.theme_mode';

class SettingsRepositoryImpl extends ISettingsRepository {
  final AppPreferencesStorage _storage;

  SettingsRepositoryImpl({
    required AppPreferencesStorage storage,
  }) : _storage = storage;

  @override
  Future<bool> getIsFirstStart() async {
    return _storage.getBool(_isFirstStartKey) ?? true;
  }

  @override
  Future<void> saveIsFirstStart(bool isFirstStart) async {
    await _storage.setBool(_isFirstStartKey, isFirstStart);
  }

  @override
  Future<AppLocal> getLocale() async {
    final raw = _storage.getString(_localeKey);
    if (raw == null) return AppLocal.en;

    for (final value in AppLocal.values) {
      if (value.name == raw) return value;
    }
    return AppLocal.en;
  }

  @override
  Future<void> saveLocale(AppLocal locale) async {
    await _storage.setString(_localeKey, locale.name);
  }

  @override
  Future<AppThemeMode> getThemeMode() async {
    final raw = _storage.getString(_themeModeKey);
    if (raw == null) return AppThemeMode.light;

    for (final value in AppThemeMode.values) {
      if (value.name == raw) return value;
    }
    return AppThemeMode.light;
  }

  @override
  Future<void> saveThemeMode(AppThemeMode themeMode) async {
    await _storage.setString(_themeModeKey, themeMode.name);
  }
}
