import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_list_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/planning_item_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';

class PlanningHomeScreenWidget extends StatefulWidget {
  const PlanningHomeScreenWidget({super.key});

  @override
  State<PlanningHomeScreenWidget> createState() =>
      _PlanningHomeScreenWidgetState();
}

class _PlanningHomeScreenWidgetState extends State<PlanningHomeScreenWidget> {
  @override
  void initState() {
    getIt<PlanningListCubit>().fetchPlanningList(
      isToRefresh: true,
    );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlanningListCubit,
        AbsPaginationState<List<PlanningListDao>>>(
      builder: (context, state) {
        return AbsNormalView(
          absNormalStatus: state.absNormalStatus,
          data: state.data ?? [],
          onTapToRefresh: () {},
          isToEnablePullToRefresh: false,
          child: PlanningItemWidget(
            dao: state.data?.firstOrNull ?? PlanningListDao(),
          ).padTop(top: 10.h).onTap(() {
            getIt<NavigationService>().pushNamed(
              RouteName.planningSuggestionScreen,
            );
          }),
        ).visible(
          state.data?.isNotEmpty ?? false,
        );
      },
    );
  }
}
