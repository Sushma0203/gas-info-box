import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/author_list_tile_widget.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/health/domain/dao/health_care_dao.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_care_list_cubit.dart';
import 'package:gas_flutter/feature/health/presentation/screen/health_care_detail_screen.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';

class HealthServicesListWidget extends StatefulWidget {
  const HealthServicesListWidget({super.key});

  @override
  State<HealthServicesListWidget> createState() =>
      _HealthServicesListWidgetState();
}

class _HealthServicesListWidgetState extends State<HealthServicesListWidget> {
  @override
  void initState() {
    // TODO: implement initState
    fetchHealthCare(isRefresh: true);
    super.initState();
  }

  void fetchHealthCare({bool isRefresh = false}) {
    context.read<HealthCareListCubit>().fetchList(
          isToRefresh: isRefresh,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthCareListCubit,
        AbsPaginationState<List<HealthCareDao>>>(
      builder: (context, state) {
        return AbsPaginationView(
          absNormalStatus: state.absNormalStatus,
          loadingWidget: ShimmerWidget(
            shimmerType: ShimmerType.basicListItem,
          ),
          data: state.data ?? [],
          onTapToRefresh: () {
            fetchHealthCare(isRefresh: true);
          },
          onLoadMore: () {
            fetchHealthCare();
          },
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.65,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
            ),
            shrinkWrap: true,
            itemCount: state.data?.length ?? 0,
            itemBuilder: (context, index) {
              final HealthCareDao? item = state.data?[index];
              return HomeServiceItemWidget(
                dao: HomeServiceItemDao.fromJson(item?.toJson() ?? {}),
                onTap: () {
                  getIt<NavigationService>().pushNamed(
                      RouteName.healthServiceDetailScreen,
                      arguments: HealthCareDetailScreenViewModel(
                         healthCareInfo: item!,
                          healthId: item?.id ?? -1,
                          title: item?.nameNe ?? item?.nameEn ?? ""
                          ));
                },
              );
            },
          ),
        );
      },
    );
  }
}
