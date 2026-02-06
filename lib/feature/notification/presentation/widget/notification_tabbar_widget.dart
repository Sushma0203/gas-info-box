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
import 'package:gas_flutter/feature/common/presentation/cubit/tabbar_cubit.dart';
import 'package:gas_flutter/feature/municipality_service/constants/municipality_service_constants.dart';
import 'package:gas_flutter/feature/notification/constant/notification_constants.dart';
import 'package:gas_flutter/feature/notification/presentation/cubit/notification_tab_cubit.dart';

class NotificationTabbarWidget extends StatefulWidget {
  final VoidCallbackWithValue<TabBarModel>? onTap;
  const NotificationTabbarWidget({
    super.key,
    this.onTap,
  });

  @override
  State<NotificationTabbarWidget> createState() =>
      _NotificationTabbarWidgetState();
}

class _NotificationTabbarWidgetState extends State<NotificationTabbarWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationTabCubit, String>(
      builder: (BuildContext context, String slugState) {
        return TabBarWidget(
            showCount: true,
            backgroundColor: AppColors.primaryColor,
            borderColor: AppColors.borderColor,
            selectedFontColor: AppColors.whiteColor,
            selectedBorderColor: AppColors.primaryColor,
            selectedTabIndex: NotificationConstants.getIndexBySlug(
              slug: slugState,
            ),
            tabItems: NotificationConstants.notificationType,
            tabType: TabType.box,
            dividerColor: AppColors.primaryColor,
            onTap: (TabBarModel? tabBarModel) {
              getIt<NotificationTabCubit>().updateSlug(tabBarModel?.slug ?? '');
              widget.onTap?.call(tabBarModel);
            });
      },
    ).padHorizontal(
      horizontal: 10.w,
    );
  }
}
