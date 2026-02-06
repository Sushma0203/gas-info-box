import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/tab_bar_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/department/constants/deparment_constants.dart';
import 'package:gas_flutter/feature/department/presentation/cubit/department_detail_tabbar_cubit.dart';

class DeparmentSericeNewsTabbarWidget extends StatelessWidget {
  const DeparmentSericeNewsTabbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DepartmentDetailTabbarCubit, String>(
      builder: (BuildContext context, String slugState) {
        return TabBarWidget(
            showCount: true,
            backgroundColor: AppColors.primaryColor,
            borderColor: AppColors.borderColor,
            selectedFontColor: AppColors.whiteColor,
            selectedBorderColor: AppColors.primaryColor,
            selectedTabIndex: DepartmentConstants.getIndexBySlug(
              slug: slugState,
            ),
            tabItems: DepartmentConstants.tabList,
            tabType: TabType.box,
            dividerColor: AppColors.primaryColor,
            onTap: (TabBarModel? tabBarModel) {
              context
                  .read<DepartmentDetailTabbarCubit>()
                  .updateSlug(tabBarModel?.slug ?? '');
            });
      },
    ).padHorizontal(
      horizontal: 10.w,
    );
  }
}
