import 'package:flutter/material.dart';
import 'package:gas_flutter/core/routing/custom_go_route.dart';
import 'package:gas_flutter/core/routing/navigation_animation.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_login_screen.dart';
import 'package:go_router/go_router.dart';

List<RouteBase> get authRouteList => <RouteBase>[
      customGoRoute(
        path: RouteName.loginScreenRoute,
        child: const SizedBox(),
        pageBuilder: (BuildContext context, GoRouterState state) {
          return slideTransition(
            context: context,
            state: state,
            child: AuthLoginScreen(),
          );
        },
      ),
    ];
