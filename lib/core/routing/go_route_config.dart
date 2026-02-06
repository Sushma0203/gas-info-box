// import 'package:gas_flutter/core/global_data/global_var_data.dart';
// import 'package:gas_flutter/core/routing/custom_go_route.dart';
// import 'package:gas_flutter/core/routing/navigation_service.dart';
// import 'package:gas_flutter/core/routing/route_config/citizens_route_config.dart';
// import 'package:gas_flutter/core/routing/route_name.dart';
// import 'package:gas_flutter/feature/auth/presentation/screen/auth_login_screen.dart';
// import 'package:gas_flutter/feature/auth/presentation/screen/auth_signup_screen.dart';
// import 'package:gas_flutter/feature/home/presentation/screen/gas_landing_screen.dart';
// import 'package:go_router/go_router.dart';

// GoRouter routerConfig = GoRouter(
//   initialLocation: getInitialLocation,
//   routes: [
//     ...citizensRouteList,
//     customGoRoute(
//       path: RouteName.loginScreenRoute,
//       child: AuthLoginScreen(),
//     ),
//     customGoRoute(
//       path: RouteName.registerScreenRoute,
//       child: AuthSignupScreen(),
//     ),
//   ],
//   navigatorKey: NavigationService.navigatorKey,
// );

import 'package:gas_flutter/core/routing/route_name.dart';

String get getInitialLocation {
  return RouteName.splashScreenRoute;
}
