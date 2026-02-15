import 'package:shared_preferences/shared_preferences.dart';

/// Minimal key-value storage abstraction for small settings/flags.
///
/// Do not use this for large/structured data. For that, introduce a dedicated
/// storage (Hive/SQLite/files) behind a repository.
abstract class AppPreferencesStorage {
  bool? getBool(String key);
  String? getString(String key);

  Future<void> setBool(String key, bool value);
  Future<void> setString(String key, String value);
}

/// SharedPreferences-based implementation.
class SharedPreferencesStorage implements AppPreferencesStorage {
  SharedPreferencesStorage({
    required SharedPreferences preferences,
  }) : _preferences = preferences;

  final SharedPreferences _preferences;

  @override
  bool? getBool(String key) => _preferences.getBool(key);

  @override
  String? getString(String key) => _preferences.getString(key);

  @override
  Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  @override
  Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }
}

