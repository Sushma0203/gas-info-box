import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/tab_bar_model.dart';
import 'package:gas_flutter/core/app_template/widget/tab_bar_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/constant/gunaso_constant.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/presentation/cubit/gunaso_status_tabbar_cubit.dart';
import 'package:gas_flutter/feature/e_sifarish/constant/sifaris_constants.dart';
import 'package:gas_flutter/feature/e_sifarish/cubit/sifarish_status_tabbar_cubit.dart';

class SifarishListStatusTabBarWidget extends StatefulWidget {
  final VoidCallbackWithValue<TabBarModel>? onTap;
  const SifarishListStatusTabBarWidget({
    super.key,
    this.onTap,
  });

  @override
  State<SifarishListStatusTabBarWidget> createState() =>
      _SifarishListStatusTabBarWidgetState();
}

class _SifarishListStatusTabBarWidgetState
    extends State<SifarishListStatusTabBarWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SifarishStatusTabbarCubit, TabBarModel>(
      builder: (BuildContext context, TabBarModel tabBarModel) {
        return TabBarWidget(
          showCount: true,
          backgroundColor: AppColors.primaryColor,
          borderColor: AppColors.borderColor,
          selectedFontColor: AppColors.whiteColor,
          selectedBorderColor: AppColors.primaryColor,
          selectedTabIndex: SifarisConstants.getIndexBySlug(
            slug: tabBarModel.slug,
          ),
          tabItems: SifarisConstants.statusType,
          tabType: TabType.box,
          dividerColor: AppColors.primaryColor,
          onTap: (TabBarModel? tabBarModel) {
            context
                .read<SifarishStatusTabbarCubit>()
                .updateSlug(tabBarModel?.slug ?? '');
            widget.onTap?.call(tabBarModel);
          },
        );
      },
    ).padHorizontal(
      horizontal: 10.w,
    );
  }
}
