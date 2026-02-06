import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/emergency_alert/presentation/cubit/my_emergency_list_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/widget/emergency_item_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class EmergencyAlertHomeWidget extends StatelessWidget {
  const EmergencyAlertHomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyEmergencyListCubit,
        AbsPaginationState<List<EmergecyAlertDto>>>(
      builder: (context, state) {
        return AbsNormalView(
          absNormalStatus: state.absNormalStatus,
          data: state.data ?? [],
          onTapToRefresh: () {},
          isToEnablePullToRefresh: false,
          child: EmergencyListWidget(
            dao: state.data?.firstOrNull ??
                EmergecyAlertDto(id: 0, description: '', image: File('')),
          ).onTap(() {
            if (getIt<MyProfileCubit>().state.myProfileState.data?.gunasoRole !=
                null) {
              getIt<NavigationService>().pushNamed(
                RouteName.adminEmergencyAlertListScreen,
              );
            } else {
              // getIt<NavigationService>().pushNamed(RouteName.gunasoListScreen);
            }
          }),
        ).visible(
          state.data?.isNotEmpty ?? false,
        );
      },
    );
  }
}

class EmergencyListWidget extends StatelessWidget {
  final EmergecyAlertDto dao;
  const EmergencyListWidget({super.key, required this.dao});

  @override
  Widget build(BuildContext context) {
    return EmergencyItemWidget(
      description: dao.description ?? '',
      id: dao.id ?? 0,
      email: dao.mobile ?? '',
      mobileNo: dao.mobile ?? '',
      status: dao.progress?.name ?? '',
      title: dao.description ?? '',
      createdAt: dao.createdAt,
    );
    //  AuthorListTileWidget(
    //   authorListTileModel: AuthorListTileModel(
    //       authorDecorationConfig: AuthorDecorationConfig(
    //         isBorderRequired: true,
    //       ),
    //       titleConfig: AuthorTitleConfig(
    //         title: dao.title,
    //       )),
    // );
  }
}
