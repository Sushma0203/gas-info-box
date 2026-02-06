import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/tab_bar_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/cubit/tabbar_cubit.dart';
import 'package:gas_flutter/feature/municipality_service/constants/municipality_service_constants.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourise_category_dao.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourise_category_tabbar_widget.dart';
import 'package:gas_flutter/feature/tourist_place/presentation/cubit/tourist_category_list_cubit.dart';

class MuncServiceTabbarWidget extends StatefulWidget {
  const MuncServiceTabbarWidget({super.key});

  @override
  State<MuncServiceTabbarWidget> createState() =>
      _MuncServiceTabbarWidgetState();
}

class _MuncServiceTabbarWidgetState extends State<MuncServiceTabbarWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabbarCubit, String>(
      builder: (BuildContext context, String slugState) {
        return TabBarWidget(
            showCount: true,
            backgroundColor: AppColors.primaryColor,
            borderColor: AppColors.borderColor,
            selectedFontColor: AppColors.whiteColor,
            selectedBorderColor: AppColors.primaryColor,
            selectedTabIndex: MunicipalityServiceConstants.getIndexBySlug(
              slug: slugState,
            ),
            itemWidth: 0.5.sw,
            tabHeight: 90.h,
            tabItems: MunicipalityServiceConstants.servicesList,
            tabType: TabType.box,
            layout: TabBarLayout.grid,
            dividerColor: AppColors.primaryColor,
            onTap: (TabBarModel? tabBarModel) {
              if (tabBarModel?.slug ==
                  MunicipalityServiceConstants.touristSlug) {
                TouriseCategoryDao? dao =
                    getIt<TouristCategoryListCubit>().state.data?.firstOrNull;
                getIt<TouriseCategoryTabbarCubit>().updateSlug(
                  dao,
                );
              }
              getIt<TabbarCubit>().updateSlug(tabBarModel?.slug ?? '');
            });
      },
    ).padHorizontal(
      horizontal: 10.w,
    );
  }
}
