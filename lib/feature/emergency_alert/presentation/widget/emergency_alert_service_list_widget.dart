import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/grid_view_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/emegency_alert_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/emergency_alerts_list_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/mixin/emergency_alert_mixin.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_screen.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';

class EmergencyAlertServiceListWidget extends StatefulWidget {
  final ViewType viewType;
  const EmergencyAlertServiceListWidget({
    super.key,
    this.viewType = ViewType.list,
  });

  @override
  State<EmergencyAlertServiceListWidget> createState() =>
      _EmergencyAlertServiceListWidgetState();
}

class _EmergencyAlertServiceListWidgetState
    extends State<EmergencyAlertServiceListWidget> with EmergencyAlertMixin {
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
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmergencyAlertListCubit,
        AbsPaginationState<List<EmergencyDao>>>(
      builder: (context, state) {
        return AbsPaginationView(
          absNormalStatus: state.absNormalStatus,
          data: state.data ?? [],
          onTapToRefresh: () {
            fetchEmergencyAlertApi(isRefresh: true);
          },
          onLoadMore: () {
            fetchEmergencyAlertApi();
          },
          child: _buildWidget(
            emergencyDaoList: state.data ?? [],
          ),
        );
      },
    );
  }

  Widget _buildWidget({
    required List<EmergencyDao> emergencyDaoList,
  }) {
    switch (widget.viewType) {
      case ViewType.list:
        return ListViewWidget(
          physics: AlwaysScrollableScrollPhysics(),
          separatorWidget: 8.horizontalSpace,
          scrollDirection: Axis.horizontal,
          items: emergencyDaoList,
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
        );

      case ViewType.grid:
        return GridViewWidget(
          items: emergencyDaoList,
          childAspectRatio: 0.9,
          padding: EdgeInsets.symmetric(vertical: 2.h),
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
        );
    }
  }
}
