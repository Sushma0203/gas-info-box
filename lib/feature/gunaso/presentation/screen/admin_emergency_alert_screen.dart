import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/my_emergency_list_cubit.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/screen/emergency_alert_detail_screen.dart';
import 'package:gas_flutter/feature/gunaso/presentation/widget/emergency_item_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/alert_progress_list_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class AdminEmergencyAlertScreen extends StatefulWidget {
  const AdminEmergencyAlertScreen({super.key});

  @override
  State<AdminEmergencyAlertScreen> createState() =>
      _AdminEmergencyAlertScreenState();
}

class _AdminEmergencyAlertScreenState extends State<AdminEmergencyAlertScreen> {
  @override
  void initState() {
    // TODO: implement initState
    getIt<MyEmergencyListCubit>().fetchEmergencyAlertList(
      isToRefresh: true,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return
        // Scaffold(
        //   appBar: AppbarWidget(
        //     title: 'आपतकालीन चेतावनीहरू',
        //   ),
        //   body:
        BlocBuilder<MyEmergencyListCubit,
            AbsPaginationState<List<EmergecyAlertDto>>>(
      builder: (context, state) {
        return ScreenPadding(
          child: AbsNormalView(
              absNormalStatus: state.absNormalStatus,
              data: state.data ?? [],
              loadingWidget: DefaultListShimmerWidget(
                itemCount: 5,
              ),
              onTapToRefresh: () {
                getIt<MyEmergencyListCubit>().fetchEmergencyAlertList(
                  isToRefresh: true,
                );
              },
              // isToEnablePullToRefresh: false,
              child: ListViewWidget<EmergecyAlertDto>(
                padding: EdgeInsets.only(top: 10.h),
                items: state.data ?? [],
                itemBuilder: (dao, index) {
                  return BlocBuilder<AlertProgressListCubit,
                      AbsPaginationState<List<AlertResponseDao>>>(
                    builder: (context, state) {
                      return EmergencyItemWidget(
                        description: dao.alertType?.name ?? '',
                        id: dao.id ?? 0,
                        email: dao.mobile ?? '',
                        mobileNo: dao.mobile ?? '',
                        createdAt: dao.createdAt,
                        status: dao.progress?.name ?? '',
                        title: dao.description ?? '',
                      ).onTap(() {
                        if (getIt<MyProfileCubit>()
                                .state
                                .myProfileState
                                .data
                                ?.role !=
                            null) {
                          getIt<NavigationService>().pushNamed(
                            RouteName.emergencyAlertDetailScreen,
                            arguments: EmergencyAlertDetailScreenArg(
                              id: dao.id.toString(),
                              name: dao.description ?? '',
                            ),
                          );
                        }
                      });
                    },
                  );
                },
              )),
        );
      },
    );
    // );
  }
}
