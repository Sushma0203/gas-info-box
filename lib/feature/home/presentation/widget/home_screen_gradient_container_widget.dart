import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class HomeScreenGradientContainerWidget extends StatelessWidget {
  final Widget? child;
  final double? height;
  final Color? color;

  final BorderRadiusGeometry? borderRadius;
  const HomeScreenGradientContainerWidget({
    super.key,
    this.child,
    this.height,
    this.borderRadius,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: color ??
            getColorByTheme(
              context: context,
              colorClass: AppColors.primaryColor,
            ),
      ),
      child: child,
    );
  }
}
