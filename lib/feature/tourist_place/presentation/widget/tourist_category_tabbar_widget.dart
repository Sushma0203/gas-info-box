import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/widget/generic_tabbar_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourise_category_dao.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourise_category_tabbar_widget.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourist_category_list_cubit.dart';
import 'dart:collection';

import 'package:gas_flutter/feature/tourist_place/presentation/mixin/tourist_list_mixin.dart';

class TouristCategoryTabbarWidget extends StatefulWidget {
  const TouristCategoryTabbarWidget({super.key});

  @override
  State<TouristCategoryTabbarWidget> createState() =>
      _TouristCategoryTabbarWidgetState();
}

class _TouristCategoryTabbarWidgetState
    extends State<TouristCategoryTabbarWidget> with TouristListMixin {
  @override
  void initState() {
    getIt<TouristCategoryListCubit>().fetchTouriseCategories(
      isToRefresh: true,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TouristCategoryListCubit,
        AbsNormalState<List<TouriseCategoryDao>>>(
      builder: (BuildContext context, state) {
        return BlocBuilder<TouriseCategoryTabbarCubit, TouriseCategoryDao?>(
          builder: (context, slugState) {
            return GenericTabBarWidget<TouriseCategoryDao>(
              showCount: true,
              backgroundColor: AppColors.primaryColor,
              borderColor: AppColors.borderColor,
              selectedFontColor: AppColors.whiteColor,
              selectedBorderColor: AppColors.primaryColor,
              selectedTabIndex: state.data?.firstOrNull?.id ?? 0,
              tabItems: state.data ?? [],
              tabType: TabType.box,
              dividerColor: AppColors.primaryColor,
              onTap: (TouriseCategoryDao? tabBarModel) {
                getIt<TouriseCategoryTabbarCubit>().updateSlug(
                  tabBarModel,
                );
                // fetchTouristList(isRefresh: true);
              },
              titleBuilder: (TouriseCategoryDao item) => item.nameNe ?? '',
            );
          },
        );
      },
    );
  }
}
