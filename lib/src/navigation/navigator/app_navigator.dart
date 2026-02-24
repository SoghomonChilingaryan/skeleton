import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
abstract class AppNavigator {
  void goNamed(String routeName, {Object? args});

  void pushNamed(
    String routeName, {
    Object? args,
    Map<String, dynamic> queryParameters = const {},
  });

  void replaceNamed(String route, {Object? extra});

  void pop<T extends Object?>([T? result]);
}


class AppNavigatorImpl extends AppNavigator {
  final GlobalKey<NavigatorState> _navigatorKey;
  AppNavigatorImpl(this._navigatorKey);

  @override
  void goNamed(String routeName, {Object? args}) {
    _navigatorKey.currentContext!.goNamed(routeName, extra: args);
  }

  @override
  void pushNamed(
    String routeName, {
    Object? args,
    Map<String, dynamic> queryParameters = const {},
  }) {
    _navigatorKey.currentContext!.pushNamed(routeName, extra: args);
  }

  @override
  void replaceNamed(String route, {Object? extra}) {
    _navigatorKey.currentContext!.replaceNamed(route, extra: extra);
  }

  @override
  void pop<T extends Object?>([T? result]) {
    if (_navigatorKey.currentContext!.canPop()) {
      _navigatorKey.currentContext!.pop<T>(result);
    }
  }
}
