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
