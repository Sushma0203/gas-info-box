import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/abs_view/abs_pagination_view.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/shimmer/shimmer_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/list_view_widget.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_service_model.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/deparment_services_list_cubit.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:gas_flutter/feature/department/presentation/widget/deparment_service_item_widget.dart';

class NagarikWadaPatraDetailScreen extends StatefulWidget {
  final DepartmentServicesScreenArg? arg;
  const NagarikWadaPatraDetailScreen({
    super.key,
    this.arg,
  });

  @override
  State<NagarikWadaPatraDetailScreen> createState() =>
      _NagarikWadaPatraDetailScreenState();
}

class _NagarikWadaPatraDetailScreenState
    extends State<NagarikWadaPatraDetailScreen> {
  @override
  void initState() {
    // TODO: implement initState
    fetchNagarikWadaPatraServices(
      isRefresh: true,
    );
    super.initState();
  }

  void fetchNagarikWadaPatraServices({
    bool isRefresh = false,
  }) {
    getIt<DeparmentServicesListCubit>().fetchServices(
      arg: widget.arg!,
      isToRefresh: isRefresh,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: widget.arg?.name ?? '',
        showBackButton: true,
      ),
      body: ScreenPadding(
        child: BlocBuilder<DeparmentServicesListCubit,
            AbsPaginationState<List<DeparmentServiceModel>>>(
          builder: (context, state) {
            return AbsPaginationView(
              loadingWidget: ShimmerWidget(
                shimmerType: ShimmerType.basicListItem,
              ),
              absNormalStatus: state.absNormalStatus,
              onTapToRefresh: () {
                if (widget.arg != null) {
                  getIt<DeparmentServicesListCubit>().fetchServices(
                    isToRefresh: true,
                    arg: widget.arg!,
                  );
                }
              },
              data: state.data ?? [],
              onLoadMore: () {
                getIt<DeparmentServicesListCubit>().fetchServices(
                  arg: widget.arg!,
                );
              },
              child: ListViewWidget<DeparmentServiceModel>(
                items: state.data ?? [],
                itemBuilder: (item, index) {
                  return DeparmentmodelItemWidget(
                    count: index + 1,
                    model: item,
                  );
                },
              ),
            );
          },
        ),
      ).padTop(top: 10.h),
    );
  }
}
