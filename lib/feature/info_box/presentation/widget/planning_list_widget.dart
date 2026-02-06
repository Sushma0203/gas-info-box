import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_list_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/program_level_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/planning_detail_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/planning_item_widget.dart';

class PlanningListWidget extends StatefulWidget {
  const PlanningListWidget({super.key});

  @override
  State<PlanningListWidget> createState() => _PlanningListWidgetState();
}

class _PlanningListWidgetState extends State<PlanningListWidget> {
  @override
  void initState() {
    getIt<PlanningListCubit>().fetchPlanningList(
      isToRefresh: true,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlanningListCubit,
        AbsPaginationState<List<PlanningListDao>>>(
      builder: (context, state) {
        return AbsPaginationView(
          onLoadMore: () {
            getIt<PlanningListCubit>().fetchPlanningList();
          },
          absNormalStatus: state.absNormalStatus,
          data: state.data ?? [],
          onTapToRefresh: () {
            getIt<PlanningListCubit>().fetchPlanningList(
              isToRefresh: true,
            );
          },
          child: ListViewWidget(
            itemCount: state.data?.length ?? 0,
            itemBuilder: (_, index) {
              final PlanningListDao item =
                  state.data?[index] ?? PlanningListDao();
              return PlanningItemWidget(dao: item).onTap(() {
                getIt<NavigationService>().pushNamed(
                  RouteName.planningDetailScreen,
                  arguments: PlanningDetailScreenArgs(
                    id: item.id ?? 0,
                    planningName: item.department,
                  ),
                );
              });
            },
            items: state.data ?? [],
          ),
        );
      },
    );
  }
}
