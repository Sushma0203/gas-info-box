import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/default_list_shimmer_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/mixin/gunaso_list_mixin.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/screen/admin_gunaso_detail_screen.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/widget/admin_gunaso_status_tabbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/widget/gunaso_list_item_widget.dart';

class AdminGunasoListScreen extends StatefulWidget {
  const AdminGunasoListScreen({super.key});

  @override
  State<AdminGunasoListScreen> createState() => _AdminGunasoListScreenState();
}

class _AdminGunasoListScreenState extends State<AdminGunasoListScreen>
    with GunasoListMixin {
  @override
  void initState() {
    fetchGunasoList(isToRefresh: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        10.verticalSpace,
        AdminGunasoStatusTabbarWidget(
          onTap: (value) {
            fetchGunasoList(
              isToRefresh: true,
            );
          },
        ),
        10.verticalSpace,
        Expanded(
          child:
              BlocBuilder<GunasoListCubit, AbsPaginationState<List<GunasoDao>>>(
            builder: (context, state) {
              return AbsPaginationView(
                loadingWidget: DefaultListShimmerWidget(
                  itemCount: 8,
                ),
                absNormalStatus: state.absNormalStatus,
                data: state.data ?? [],
                onTapToRefresh: () {
                  fetchGunasoList(isToRefresh: true);
                },
                onLoadMore: () {},
                child: ScreenPadding(
                  child: ListViewWidget<GunasoDao>(
                    items: state.data ?? [],
                    itemBuilder: (item, index) {
                      return GunasoListItemWidget(
                        dao: item,
                      ).onTap(
                        () {
                          getIt<NavigationService>().pushNamed(
                            RouteName.adminGunasoDetailScreen,
                            arguments: AdminGunasoDetailScreenArg(
                              id: item.id.toString(),
                              name: item.title,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
