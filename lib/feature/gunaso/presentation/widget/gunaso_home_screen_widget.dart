import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/constant/gunaso_constant.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/widget/gunaso_list_item_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class GunasoHomeScreenWidget extends StatelessWidget {
  const GunasoHomeScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GunasoListCubit, AbsPaginationState<List<GunasoDao>>>(
      builder: (context, state) {
        return AbsNormalView(
          absNormalStatus: state.absNormalStatus,
          data: state.data ?? [],
          onTapToRefresh: () {},
          isToEnablePullToRefresh: false,
          child: GunasoListItemWidget(
            dao: state.data?.firstOrNull ?? GunasoDao(),
          ).onTap(() {
            if (getIt<MyProfileCubit>().state.myProfileState.data?.gunasoRole !=
                null) {
              getIt<NavigationService>().pushNamed(
                RouteName.adminGunasoListScreen,
              );
            } else {
              getIt<NavigationService>().pushNamed(RouteName.gunasoListScreen);
            }
          }),
        ).visible(
          state.data?.isNotEmpty ?? false,
        );
      },
    );
  }
}
