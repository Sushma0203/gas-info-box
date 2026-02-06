import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/cubit/tabbar_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/view_all_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/emegency_alert_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alerts_list_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/mixin/emergency_alert_mixin.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_screen.dart';
import 'package:gas_flutter/feature/home/constants/home_screen_constant.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';
import 'package:gas_flutter/feature/municipality_service/constants/municipality_service_constants.dart';

class EmergencyAlertServiceGridWidget extends StatefulWidget {
  const EmergencyAlertServiceGridWidget({super.key});

  @override
  State<EmergencyAlertServiceGridWidget> createState() =>
      _EmergencyAlertServiceGridWidgetState();
}

class _EmergencyAlertServiceGridWidgetState
    extends State<EmergencyAlertServiceGridWidget> with EmergencyAlertMixin {
  // List<HomeServiceItemDao> list = [
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlertappIconPng,
  //     title: 'Road',
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlertappIconPng,
  //     title: 'Electricity',
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlertappIconPng,
  //     title: 'Human',
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlertappIconPng,
  //     title: 'Human',
  //   ),
  // ];

  // List<HomeServiceItemDao> list = [
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.complaints,
  //     title: l10.complaint,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.ambulancePng,
  //     title: l10.ambulance,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.fileTruck,
  //     title: l10.fire_brigade,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.drainage,
  //     title: l10.drinage,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.saobahan,
  //     title: l10.sab_bahan,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.sadakKhaneko,
  //     title: l10.sadak_khaneko,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.street_lights,
  //     title: l10.street_light,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.disaster,
  //     title: l10.disaster,
  //   ),
  //   HomeServiceItemDao(
  //     asset: AssetSource.emergenecyAlert.dairyCattlePng,
  //     title: l10.dairy_cattle,
  //   ),
  // ];

  @override
  void initState() {
    fetchEmergencyAlertApi(isRefresh: true);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ViewAllWidget(
          onTap: () {
            getIt<TabbarCubit>()
                .updateSlug(MunicipalityServiceConstants.emergencyAlertSlug);

            getIt<BottomNavCubit>().updateBottomNavBar(
              currentIndex: 1,
              activeSlug: HomeScreenConstant.serviceScreenSlug,
            );
          },
          title: l10.emergency_alert,
        ),
        10.verticalSpace,
        SizedBox(
          height: 130.h,
          child: BlocBuilder<EmergencyAlertListCubit,
              AbsPaginationState<List<EmergencyDao>>>(
            builder: (context, state) {
              return AbsNormalView(
                isToEnablePullToRefresh: false,
                absNormalStatus: state.absNormalStatus,
                onTapToRefresh: () {},
                child: ListViewWidget<EmergencyDao>(
                  physics: AlwaysScrollableScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  items: state.data ?? [],
                  itemBuilder: (item, int index) {
                    return HomeServiceItemWidget(
                      dao: HomeServiceItemDao(
                        asset: item.logo,
                        title: isEnglish ? item.name : item.nameNe,
                      ),
                      onTap: () {
                        getIt<NavigationService>().pushNamed(
                          RouteName.emergencyAlertScreen,
                          arguments: AlertScreenArgs(
                            emergencyDao: item,
                          ),
                        );
                      },
                    );
                  },
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
