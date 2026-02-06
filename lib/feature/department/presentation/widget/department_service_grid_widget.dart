import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_normal_view.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/view_all_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_list_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:gas_flutter/feature/home/constants/home_screen_constant.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';

class DepartmentServiceGridWidget extends StatefulWidget {
  final ViewType viewType;
  final bool showViewAll;
  const DepartmentServiceGridWidget({
    super.key,
    this.viewType = ViewType.list,
    this.showViewAll = true,
  });

  @override
  State<DepartmentServiceGridWidget> createState() =>
      _DepartmentServiceListWidgetState();
}

class _DepartmentServiceListWidgetState
    extends State<DepartmentServiceGridWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.showViewAll) ...{
          ViewAllWidget(
            onTap: () {
              getIt<BottomNavCubit>().updateBottomNavBar(
                currentIndex: 1,
                activeSlug: HomeScreenConstant.serviceScreenSlug,
              );
            },
            title: l10.department,
          ),
          10.verticalSpace,
        },
        BlocBuilder<DeparmentListCubit,
            AbsPaginationState<List<DeparmentModel>>>(
          builder: (context, state) {
            List<DeparmentModel> list = [...state.data ?? []];
            return widget.viewType == ViewType.list
                ? AbsNormalView(
                    absNormalStatus: state.absNormalStatus,
                    onTapToRefresh: () {},
                    isToEnablePullToRefresh: false,
                    child: _buildServiceWidget(
                      list: list,
                    ),
                  )
                : Expanded(
                    child: AbsPaginationView(
                      data: state.data ?? [],
                      onLoadMore: () {
                        getIt<DeparmentListCubit>().fetchDeparments();
                      },
                      loadingWidget: DefaultListShimmerWidget(),
                      absNormalStatus: state.absNormalStatus,
                      onTapToRefresh: () => getIt<DeparmentListCubit>()
                          .fetchDeparments(isToRefresh: true),
                      child: _buildServiceWidget(list: list),
                    ),
                  );
          },
        ),
        30.verticalSpace,
      ],
    );
  }

  Widget _buildServiceWidget({
    required List<DeparmentModel> list,
  }) {
    switch (widget.viewType) {
      case ViewType.list:
        return SizedBox(
          height: 160.h,
          child: ListViewWidget(
            physics: AlwaysScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            items: list,
            itemBuilder: (item, int index) {
              return HomeServiceItemWidget(
                onTap: () {
                  getIt<NavigationService>().pushNamed(
                    RouteName.deparmentDetailScreen,
                    arguments: item,
                  );
                },
                dao: HomeServiceItemDao.fromJson(
                  item.toJson(),
                ),
              );
            },
          ),
        );

      case ViewType.grid:
        return GridView.builder(
          padding: EdgeInsets.zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.8,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
          ),
          shrinkWrap: true,
          itemCount: list.length,
          itemBuilder: (context, index) {
            return HomeServiceItemWidget(
              onTap: () {
                getIt<NavigationService>().pushNamed(
                  RouteName.deparmentDetailScreen,
                  arguments: DeparmentModel(
                    id: list[index].id,
                    nameEn: list[index].nameEn,
                    nameNp: list[index].nameNp,
                    asset: list[index].asset,
                    deparmentInfo: list[index].deparmentInfo,
                  ),
                );
              },
              dao: HomeServiceItemDao.fromJson(
                list[index].toJson(),
              ),
            );
          },
        );
    }
  }
}
