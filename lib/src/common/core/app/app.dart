import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/settings/bloc/settings_bloc.dart';
import '../../../features/settings/domain/app_theme_mode.dart';
import '../../../features/settings/domain/settings_repository.dart';
import '../../../features/splash/screens/splash_screen.dart';
import '../config/app_config.dart';
import '../di/di_container.dart';
import '../di/di_setup.dart';
import '../../functions/app_local_extensions.dart';
import '../../theme/app_theme.dart';
import 'app_provider_scope.dart';

class App extends StatelessWidget {
  const App({super.key, required this.appConfig});

  final AppConfig appConfig;

  @override
  Widget build(BuildContext context) {
    // Build DI first (async) before MaterialApp, then bootstrap the real app.
    return SplashScreen(
      child: const _AppAfterDi(),
      diSetup: () => diSetup(appConfig),
    );
  }
}

class _AppAfterDi extends StatelessWidget {
  const _AppAfterDi();

  @override
  Widget build(BuildContext context) {
    final initialEvent = SettingsInitialEvent(
      platformLanguageCod: PlatformDispatcher.instance.locale.languageCode,
      isDarkTheme:
          PlatformDispatcher.instance.platformBrightness == Brightness.dark,
    );
    final resolver = context.read<Resolver>();

    return BlocProvider<SettingsBloc>(
      create: (_) => SettingsBloc(
        repository: resolver.resolve<ISettingsRepository>(),
      )..add(initialEvent),
      child: const _AppShell(),
    );
  }
}

class _AppShell extends StatelessWidget {
  const _AppShell();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        final appTheme = AppTheme();
        return MaterialApp(
          theme: appTheme.lightTheme,
          darkTheme: appTheme.darkTheme,
          themeMode: state.themeMode == AppThemeMode.dark
              ? ThemeMode.dark
              : ThemeMode.light,
          locale: state.appLocal.toFlutterLocale,
          debugShowCheckedModeBanner: false,
          home: const AppProviderScope(),
          builder: (context, child) {
            final mediaQueryData = MediaQuery.of(context);
            final scale = mediaQueryData.textScaler.clamp(
              minScaleFactor: 1.0,
              maxScaleFactor: 1.1,
            );
            return MediaQuery(
              data: mediaQueryData.copyWith(textScaler: scale),
              child: child!,
            );
          },
        );
      },
    );
  }
}
