import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/feature/call/application/call_coordinator.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';
import 'package:gas_flutter/feature/call/presentation/widget/call_overlay_layer.dart';
import 'package:gas_flutter/feature/chat/presentation/screen/chat_landing_screen.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';
import 'package:gas_flutter/feature/home/constants/home_screen_constant.dart';
import 'package:gas_flutter/feature/home/presentation/mixin/gas_initial_load_mixin.dart';
import 'package:gas_flutter/feature/home/presentation/screen/home_screen.dart';
import 'package:gas_flutter/feature/home/presentation/screen/news_notice_screen.dart';
import 'package:gas_flutter/feature/home/presentation/widget/bottom_nav_bar_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/feature_in_dev_widget.dart';
import 'package:gas_flutter/feature/municipality_service/presentation/screen/munc_service_screen.dart';
import 'package:gas_flutter/feature/notification/presentation/screen/notification_screen.dart';

class GasLandingScreen extends StatefulWidget {
  const GasLandingScreen({super.key});

  @override
  State<GasLandingScreen> createState() => _GasLandingScreenState();
}

class _GasLandingScreenState extends State<GasLandingScreen>
    with GasInitialLoadMixin {
  final List<Widget> widgetList = [
    HomeScreen(),
    MuncServiceScreen(),
    NewsNoticeScreen(),
    NotificationScreen(),
    if (AppGlobalVarData.isAuthenticated) ChatLandingScreen(),
    FeatureInDevWidget()
  ];
  DateTime? currentBackPressTime;

  @override
  void initState() {
    loadInitialData();
    _bootstrapCallService();
    super.initState();
  }

  Future<void> _bootstrapCallService() async {
    final userId = getCurrentUserId?.toString();
    debugPrint('[CallBootstrap] userId=$userId');
    if (userId == null) {
      return;
    }
    final participant = CallParticipant(
      id: userId,
      displayName: 'You',
    );
    await CallCoordinator.instance.ensureInitialized(self: participant);
  }

  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      showToast(message: "Tap back again  to exit app.");
      return Future.value(false);
    }
    exit(0);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Stack(
        children: [
          BlocBuilder<BottomNavCubit, (int currentIndex, String activeSlug)>(
            builder: (context, state) {
              return Scaffold(
                body: widgetList[state.$1],
                bottomNavigationBar: BottomNavBarWidget(
                  currIndex: state.$1,
                  items: HomeScreenConstant.navBarList,
                ),
              );
            },
          ),
          const CallOverlayLayer(),
        ],
      ),
    );
  }
}
