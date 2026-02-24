import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../navigator/app_rout.dart';

class AppRouter {
  static final navigatorKey = GlobalKey<NavigatorState>(
    debugLabel: 'navigatorKey',
  );

  // static final _shellRouteNavigatorKey =
  //     GlobalKey<NavigatorState>(debugLabel: '_shellRouteNavigatorKey');

  GoRouter get router => _router;

  final GoRouter _router = GoRouter(
    observers: [
      // AnalyticsNavigatorObserver(DiContainer().resolve<IAnalytics>()),
    ],
    initialLocation: '${AppRout.appRout}${AppRout.home}',
    navigatorKey: navigatorKey,
    debugLogDiagnostics: kDebugMode,
    routes: <RouteBase>[
      GoRoute(
        name: AppRout.appRout,
        path: AppRout.appRout,
        redirect: (context, state) => null,
        routes: [
          GoRoute(
            name: AppRout.home,
            path: AppRout.home,
            builder: (context, state) => const Placeholder(),
          ),
        ],
      ),
    ],
  );
}
