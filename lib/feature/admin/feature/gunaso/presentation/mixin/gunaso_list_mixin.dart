import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_status_tabbar_cubit.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';

mixin GunasoListMixin {
  String get selectedTab => getIt<GunasoStatusTabbarCubit>().state;

  void fetchGunasoList({
    bool isToRefresh = false,
  }) {
    getIt<GunasoListCubit>().fetchGunasoList(
      isToRefresh: isToRefresh,
      status: selectedTab,
      param: PaginationFilterParamModel().copyWith(),
    );
  }
}
