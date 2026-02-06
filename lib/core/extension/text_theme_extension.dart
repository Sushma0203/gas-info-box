import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

String fontFamily = 'Poppins';

extension TextThemeExtension on BuildContext {
  TextTheme get textTheme => TextTheme(
        headlineLarge: TextStyle(
          fontFamily: fontFamily,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
          fontSize: 20.sp,
          color: AppColors.textColor.lightModeColor,
        ),
        headlineMedium: TextStyle(
          fontFamily: fontFamily,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
          fontSize: 17.sp,
          color: AppColors.textColor.lightModeColor,
        ),
        titleSmall: TextStyle(
          fontFamily: fontFamily,
          letterSpacing: 0.2,
          fontWeight: FontWeight.w600,
          fontSize: 10.sp,
          color: AppColors.textColor.lightModeColor,
        ),
        bodyMedium: TextStyle(
          fontFamily: fontFamily,
          letterSpacing: 0.2,
          fontWeight: FontWeight.w400,
          fontSize: 14.sp,
          color: AppColors.textColor.lightModeColor,
        ),
        bodySmall: TextStyle(
          fontFamily: fontFamily,
          letterSpacing: 0.2,
          fontWeight: FontWeight.w400,
          fontSize: 13.sp,
          color: AppColors.textColor.lightModeColor,
        ),
      );
}
