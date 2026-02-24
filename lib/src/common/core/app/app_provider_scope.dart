// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../navigation/navigator/app_navigator.dart';
import '../../../navigation/router/app_router.dart';

class AppProviderScope extends StatefulWidget {
  const AppProviderScope({super.key});

  @override
  State<AppProviderScope> createState() => _AppProviderScopeState();
}

class _AppProviderScopeState extends State<AppProviderScope> {
  late final AppRouter _appRouter;
  late final AppNavigator _appNavigator;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter();
    _appNavigator = AppNavigatorImpl(AppRouter.navigatorKey);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        Provider<AppNavigator>(create: (_) => _appNavigator),
      ],
      child: Router(
        backButtonDispatcher: RootBackButtonDispatcher(),
        routeInformationProvider: _appRouter.router.routeInformationProvider,
        routeInformationParser: _appRouter.router.routeInformationParser,
        routerDelegate: _appRouter.router.routerDelegate,
      ),
    );
  }
}
