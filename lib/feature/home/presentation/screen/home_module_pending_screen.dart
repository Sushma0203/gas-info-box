import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/tab_bar_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_gunaso_list_screen.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/admin_emergency_alert_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/screen/gunaso_list_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_suggestion_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class HomeModulePendingScreen extends StatefulWidget {
  const HomeModulePendingScreen({super.key});

  @override
  State<HomeModulePendingScreen> createState() =>
      _HomeModulePendingScreenState();
}

class _HomeModulePendingScreenState extends State<HomeModulePendingScreen> {
  final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);
  final List<TabBarModel> _homePendingList = [
    TabBarModel(rank: 0, slug: 'gunaso', title: 'गुनासो'),
    TabBarModel(rank: 1, slug: 'emergency', title: 'आपतकालीन चेतावनीहरू'),
    TabBarModel(rank: 2, slug: 'planning', title: 'आवेदन'),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppbarWidget(
        title: 'आवेदनहरू',
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          ValueListenableBuilder(
              valueListenable: _currentIndex,
              builder: (_, currentIndex, __) {
                return TabBarWidget(
                        backgroundColor: AppColors.primaryColor,
                        borderColor: AppColors.borderColor,
                        selectedFontColor: AppColors.whiteColor,
                        selectedBorderColor: AppColors.primaryColor,
                        selectedTabIndex: currentIndex,
                        tabType: TabType.box,
                        dividerColor: AppColors.primaryColor,
                        onTap: (val) {
                          _currentIndex.value = val?.rank ?? 0;
                        },
                        tabItems: _homePendingList)
                    .padHorizontal(horizontal: 10.w);
              }),
          10.verticalSpace,
          ValueListenableBuilder(
              valueListenable: _currentIndex,
              builder: (_, currentIndex, __) {
                return getWidgetBasedOnSelectedItemIndex(
                    selectedItemIndex: currentIndex);
              })
        ],
      ),
    ));
  }

  Widget getWidgetBasedOnSelectedItemIndex({required int selectedItemIndex}) {
    switch (selectedItemIndex) {
      case 0:
        return Expanded(
            child:
                getIt<MyProfileCubit>().state.myProfileState.data?.gunasoRole !=
                        null
                    ? AdminGunasoListScreen()
                    : GunasoListScreen());
      case 1:
        return Expanded(child: AdminEmergencyAlertScreen());
      case 2:
        return Expanded(child: PlanningSuggestionScreen());
      default:
        return SizedBox.shrink();
    }
  }
}
