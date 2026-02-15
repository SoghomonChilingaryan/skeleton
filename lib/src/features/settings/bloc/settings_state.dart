part of 'settings_bloc.dart';

final class SettingsState extends Equatable {
  const SettingsState({
    this.appLocal = AppLocal.en,
    this.themeMode = AppThemeMode.light,
  });

  final AppLocal appLocal;
  final AppThemeMode themeMode;

  @override
  List<Object?> get props => [appLocal, themeMode];

  SettingsState copyWith({
    AppLocal? appLocal,
    AppThemeMode? themeMode,
  }) {
    return SettingsState(
      appLocal: appLocal ?? this.appLocal,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}
