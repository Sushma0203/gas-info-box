import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/tabbar_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/employee_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/representative_list_cubit.dart';
import 'package:gas_flutter/feature/info_box/presentation/screen/representative/representative_list_screen.dart';
import 'package:gas_flutter/feature/info_box/presentation/widget/employee_card_widget.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => EmployeeListScreenState();
}

class EmployeeListScreenState extends State<EmployeeListScreen> {
  @override
  void initState() {
    fetchEmployee(isRefresh: true);

    super.initState();
  }

  void fetchEmployee({bool isRefresh = false}) {
    context.read<EmployeeListCubit>().fetchEmployee(
          isToRefresh: isRefresh,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'कर्मचारी',
      ),
      body: BlocBuilder<EmployeeListCubit, AbsNormalState<RepresentiveDao>>(
        builder: (context, state) {
          final List<PalikaLevel> palikaList = state.data?.palikaLevel ?? [];

          final List<WardLevel> wardList = state.data?.wardLevel ?? [];

// tabbar and its view

          return AbsNormalView(
            absNormalStatus: state.absNormalStatus,
            onTapToRefresh: () {
              fetchEmployee(isRefresh: true);
            },
            data: [state.data],
            child: DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  CustomTabBar(
                    tabs: [
                      Tab(
                        text: 'पालिका तह',
                      ),
                      Tab(text: 'वडा तह'),
                    ],
                  ),
                  10.verticalSpace,
                  Expanded(
                    child: TabBarView(
                      children: [
                        PalikaLevelListWidget(
                          palikaList: palikaList,
                        ),
                        WardLevelListWidget(
                          wardList: wardList,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
