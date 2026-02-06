import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class CourserSliderIndicatorWidget extends StatelessWidget {
  const CourserSliderIndicatorWidget(
      {super.key, required this.index, required this.currentIndex});
  final int index;
  final int currentIndex;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 5.0.w,
      height: 5.0.h,
      margin: EdgeInsets.symmetric(horizontal: 4.0),
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: getColorByTheme(
            context: context,
            colorClass: currentIndex == index
                ? AppColors.primaryColor
                : AppColors.greyColor,
          )),
    );
  }
}
