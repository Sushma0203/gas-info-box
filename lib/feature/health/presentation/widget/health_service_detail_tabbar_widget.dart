import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/tab_bar_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/health/constant/health_constants.dart';
import 'package:gas_flutter/feature/health/presentation/cubit/health_service_detail_tabbar_cubit.dart';

class HealthServiceDetailTabbarWidget extends StatefulWidget {
  const HealthServiceDetailTabbarWidget({super.key});

  @override
  State<HealthServiceDetailTabbarWidget> createState() =>
      _HealthServiceDetailTabbarWidgetState();
}

class _HealthServiceDetailTabbarWidgetState
    extends State<HealthServiceDetailTabbarWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthServiceDetailTabbarCubit, String>(
      builder: (BuildContext context, String slugState) {
        return TabBarWidget(
            showCount: true,
            backgroundColor: AppColors.primaryColor,
            borderColor: AppColors.borderColor,
            selectedFontColor: AppColors.whiteColor,
            selectedBorderColor: AppColors.primaryColor,
            selectedTabIndex: HealthConstants.getIndexBySlug(
              slug: slugState,
            ),
            tabItems: HealthConstants.list,
            tabType: TabType.box,
            dividerColor: AppColors.primaryColor,
            onTap: (TabBarModel? tabBarModel) {
              getIt<HealthServiceDetailTabbarCubit>()
                  .updateSlug(tabBarModel?.slug ?? '');
            });
      },
    ).padHorizontal(
      horizontal: 10.w,
    );
  }
}
