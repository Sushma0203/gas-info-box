import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class CardContainerWidget extends StatelessWidget {
  final Widget child;
  final double? height;
  final double? width;
  final ColorModel? colorModel;
  final double? borderRadius;
  const CardContainerWidget({
    required this.child,
    super.key,
    this.height,
    this.width,
    this.borderRadius,
    this.colorModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
        border: Border.all(
          width: 0,
          color: Theme.of(context).shadowColor.withOpacity(0.2),
        ),
        color: getColorByTheme(
          context: context,
          colorClass: ColorModel(
            lightModeColor: getColorByTheme(
                context: context,
                colorClass: colorModel ?? AppColors.whiteColor),
            darkModeColor:
                AppColors.dialogBgColor.darkModeColor.withOpacity(0.3),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.09),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),

          // BoxShadow(
          //   color: Colors.black.withOpacity(0.03), // Lighter shadow color
          //   blurRadius: 6, // Slightly increased blur for a softer effect
          //   offset: Offset(0, 4), // Subtle vertical offset
          // ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      child: child,
    );
  }
}

class ShadowBorderContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? borderRadius;
  final Color? bgColor;
  const ShadowBorderContainer(
      {super.key,
      required this.child,
      this.bgColor,
      this.width,
      this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 15.h),
      width: width,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: bgColor ?? Colors.white,
        borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: child,
    );
  }
}
