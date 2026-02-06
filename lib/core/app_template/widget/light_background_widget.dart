import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class LightBackGroundWidget extends StatelessWidget {
  final Widget child;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final ColorModel? colorModel;

  const LightBackGroundWidget({
    super.key,
    required this.child,
    this.margin,
    this.padding,
    this.colorModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
            color: getColorByTheme(
                colorClass: AppColors.primaryColor, context: context)),
        color: getColorByTheme(
          context: context,
          colorClass: colorModel ?? AppColors.lightGreyColor,
        ),
      ),
      child: child,
    );
  }
}
