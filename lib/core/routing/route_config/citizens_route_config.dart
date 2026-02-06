import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/routing/custom_go_route.dart';
import 'package:gas_flutter/core/routing/navigation_animation.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_list_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/department_detail_tabbar_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/screen/deparment_detail_screen.dart';
import 'package:gas_flutter/feature/department/presentation/screen/deparment_news_detail_screen.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:gas_flutter/feature/educational/presentation/cubit/educational_list_cubit.dart';
import 'package:gas_flutter/feature/educational/presentation/screen/educational_list_screen.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_screen.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_detail_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/screen/health_care_detail_screen.dart';
import 'package:gas_flutter/feature/health/presentation/screen/health_care_list_screen.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_article_list_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/home_notice_detail_cubit.dart';
import 'package:gas_flutter/feature/home/presentation/screen/bottom_navigationbar_scaffold.dart';
import 'package:gas_flutter/feature/home/presentation/screen/home_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/news_notice_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_detail_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/employee/employee_detali_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/employee/employee_list_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/representative/representative_list_screen.dart';
import 'package:gas_flutter/feature/municipality_service/presentation/screen/munc_service_screen.dart';
import 'package:gas_flutter/feature/notification/presentation/screen/notification_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/profile_screen.dart';
import 'package:go_router/go_router.dart';

List<RouteBase> get citizensRouteList => <RouteBase>[
      StatefulShellRoute.indexedStack(
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              customGoRoute(
                path: RouteName.homeScreen,
                child: const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              customGoRoute(
                path: RouteName.serviceScreen,
                child: const MuncServiceScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              customGoRoute(
                path: RouteName.newsAndNoticeScreen,
                child: const NewsNoticeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              customGoRoute(
                path: RouteName.notification,
                child: const NotificationScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              customGoRoute(
                path: RouteName.chatScreen,
                child: ChatHomeConversationList(),
              ),
            ],
          ),
        ],
        builder: (BuildContext context, GoRouterState state,
            StatefulNavigationShell navigationShell) {
          return BottomNavigationBarScaffold(
            navigationShell: navigationShell,
          );
        },
      ),
      customGoRoute(
        path: RouteName.profileScreenRoute,
        child: ProfileScreen(),
      ),
      customGoRoute(
        path: RouteName.emergencyAlertScreen,
        pageBuilder: (context, state) {
          return fadeTransition(
            context: context,
            state: state,
            child: EmergencyAlertScreen(
              arg: state.extra as AlertScreenArgs,
            ),
          );
        },
        child: SizedBox(),
      ),
      customGoRoute(
        path: RouteName.deparmentServiceScreen,
        pageBuilder: (context, state) {
          return fadeTransition(
            context: context,
            state: state,
            child: DepartmentServicesScreen(
              arg: state.extra as DepartmentServicesScreenArg,
            ),
          );
        },
        child: SizedBox(),
      ),
      customGoRoute(
        path: RouteName.deparmentDetailScreen,
        pageBuilder: (context, state) {
          return fadeTransition(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) => DepartmentDetailTabbarCubit(),
              child: DeparmentDetailScreen(
                arg: state.extra as DeparmentModel,
              ),
            ),
          );
        },
        child: SizedBox(),
      ),
      customGoRoute(
        path: RouteName.newDetailScreen,
        pageBuilder: (context, state) {
          return fadeTransition(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) => HomeArticleListCubit(),
              child: DeparmentNewsDetailScreen(
                articleId: state.extra as int,
              ),
            ),
          );
        },
        child: SizedBox(),
      ),
      customGoRoute(
        path: RouteName.noticeDetailScreen,
        pageBuilder: (context, state) {
          return fadeTransition(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) => HomeNoticeDetailCubit(),
              child: DeparmentNewsDetailScreen(
                articleId: state.extra as int,
              ),
            ),
          );
        },
        child: SizedBox(),
      ),
      // customGoRoute(
      //   path: RouteName.representiveDetailScreen,
      //   pageBuilder: (context, state) {
      //     return fadeTransition(
      //       context: context,
      //       state: state,
      //       child: BlocProvider(
      //         create: (context) => RepresentativeDetailCubit(),
      //         child:
      //         RepresentativeDetailScreen(
      //           id: state.extra as int,
      //         ),
      //       ),
      //     );
      //   },
      //   child: SizedBox(),
      // ),
      customGoRoute(
        path: RouteName.employeeDetailScreen,
        pageBuilder: (context, state) {
          return fadeTransition(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) => EmployeeDetailCubit(),
              child: EmployeeDetailScreen(
                id: state.extra as int,
              ),
            ),
          );
        },
        child: SizedBox(),
      ),
      customGoRoute(
        path: RouteName.representiveListScreen,
        child: BlocProvider(
          create: (context) => RepresentativeListCubit(),
          child: RepresentativeListScreen(),
        ),
      ),
      customGoRoute(
        path: RouteName.employeeListScreen,
        child: BlocProvider(
          create: (context) => EmployeeListCubit(),
          child: EmployeeListScreen(),
        ),
      ),
       customGoRoute(
        path: RouteName.healthCareListScreen,
        child: BlocProvider(
          create: (context) => HealthCareListCubit(),
          child: HealthCareListScreen(),
        ),
      ),
      customGoRoute(
        path: RouteName.healthServiceDetailScreen,
        pageBuilder: (context, state) {
          return fadeTransition(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) => HealthCareDetailCubit(),
              child: HealthCareDetailScreen(
                viewModel: state.extra as HealthCareDetailScreenViewModel,
              ),
            ),
          );
        },
        child: SizedBox(),
      ),

       customGoRoute(
        path: RouteName.educationalListScreen,
        child: BlocProvider(
          create: (context) => EducationalListCubit(),
          child: EducationalListScreen(),
        ),
      ),
    ];
