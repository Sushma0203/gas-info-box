import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static GlobalKey<NavigatorState> shellANavigatorKey =
      GlobalKey<NavigatorState>();
  static GlobalKey<NavigatorState> shellBNavigatorKey =
      GlobalKey<NavigatorState>();

  Future<T?> pushNamed<T extends Object?>(
    String name, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? arguments,
  }) =>
      navigatorKey.currentState!.pushNamed(
        name,
        arguments: arguments,
      );

  void pop<T extends Object?>([T? result]) =>
      navigatorKey.currentState!.pop(result);

  bool canPop() => navigatorKey.currentState!.canPop();

  void goBackUntil(String desiredRoute) {
    return navigatorKey.currentState!.popUntil((
      Route<dynamic> route,
    ) {
      return route.settings.name == desiredRoute;
    });
  }

  void pushReplacementNamed(
    String name, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, dynamic> queryParameters = const <String, dynamic>{},
    Object? arguments,
  }) =>
      navigatorKey.currentState!.pushReplacementNamed(
        name,
        arguments: arguments,
      );

  Future pushNamedAndRemoveUntil(String route, bool popToInitial,
      {dynamic arguments}) {
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
        route, (pop) => popToInitial,
        arguments: arguments);
  }

  BuildContext getNavigationContext() => navigatorKey.currentContext!;
}
