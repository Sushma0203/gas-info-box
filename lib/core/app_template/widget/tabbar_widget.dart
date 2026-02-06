import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/font_style_extension.dart';

class CustomTabBar extends StatelessWidget {
  final List<Tab> tabs;
  final TabController? controller;

  const CustomTabBar({
    Key? key,
    required this.tabs,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      indicator: UnderlineTabIndicator(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: AppColors.primaryColor.lightModeColor,
          width: 2.0,
        ),
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      labelColor: AppColors.primaryColor.lightModeColor,
      indicatorAnimation: TabIndicatorAnimation.linear,
      indicatorColor: AppColors.primaryColor.lightModeColor,
      dividerHeight: 0.2,
      // labelStyle: TextStyle(
      //   fontSize: 16.sp,
      //   fontWeight: FontWeight.w500,
      // ),
      labelStyle: context.getFontStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
      ),
      tabs: tabs,
    );
  }
}
