// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../domain/app_locals.dart';
import '../domain/app_theme_mode.dart';
import '../domain/settings_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final ISettingsRepository _repository;

  SettingsBloc({
    required ISettingsRepository repository,
  })  : _repository = repository,
        super(const SettingsState()) {
    on<SettingsEvent>((event, emit) async {
      switch (event) {
        case SettingsInitialEvent():
          return _initial(event, emit);
        case SettingsChangeLanguageEvent():
          return _changeLanguage(event, emit);
        case SettingsChangeThemeEvent():
          return _changeTheme(event, emit);
      }
    });
  }

  Future<void> _initial(
    SettingsInitialEvent event,
    Emitter<SettingsState> emit,
  ) async {
    final isFirstStart = await _repository.getIsFirstStart();
    if (isFirstStart) {
      await _repository.saveIsFirstStart(false);

      final platformLocal = AppLocal.fromLanguageCode(event.platformLanguageCod);
      final themeMode = event.isDarkTheme ? AppThemeMode.dark : AppThemeMode.light;

      await _repository.saveLocale(platformLocal);
      await _repository.saveThemeMode(themeMode);

      emit(
        state.copyWith(
          appLocal: platformLocal,
          themeMode: themeMode,
        ),
      );
      return;
    }

    final local = await _repository.getLocale();
    final themeMode = await _repository.getThemeMode();
    emit(state.copyWith(appLocal: local, themeMode: themeMode));
  }

  Future<void> _changeLanguage(
    SettingsChangeLanguageEvent event,
    Emitter<SettingsState> emit,
  ) async {
    await _repository.saveLocale(event.appLocal);
    emit(state.copyWith(appLocal: event.appLocal));
  }

  Future<void> _changeTheme(
    SettingsChangeThemeEvent event,
    Emitter<SettingsState> emit,
  ) async {
    await _repository.saveThemeMode(event.themeMode);
    emit(state.copyWith(themeMode: event.themeMode));
  }
}
