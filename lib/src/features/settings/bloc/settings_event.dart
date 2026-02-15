part of 'settings_bloc.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

final class SettingsInitialEvent extends SettingsEvent {
  const SettingsInitialEvent({
    required this.platformLanguageCod,
    required this.isDarkTheme,
  });

  final String platformLanguageCod;
  final bool isDarkTheme;

  @override
  List<Object?> get props => [platformLanguageCod, isDarkTheme];
}

final class SettingsChangeLanguageEvent extends SettingsEvent {
  const SettingsChangeLanguageEvent(this.appLocal);

  final AppLocal appLocal;

  @override
  List<Object?> get props => [appLocal];
}

final class SettingsChangeThemeEvent extends SettingsEvent {
  const SettingsChangeThemeEvent(this.themeMode);

  final AppThemeMode themeMode;

  @override
  List<Object?> get props => [themeMode];
}
