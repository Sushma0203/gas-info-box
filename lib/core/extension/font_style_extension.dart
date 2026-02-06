import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';

extension FontStyleExtension on BuildContext {
  TextStyle getFontStyle({
    required double fontSize,
    FontWeight? fontWeight,
    ColorModel? color,
    FontStyle? fontStyle,
    double? letterSpacing = 0,
    double? wordSpacing,
    double? height,
    String? fontFamily = "Poppins",
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.w400,
      color: getColorByTheme(
        context: getIt<NavigationService>().getNavigationContext(),
        colorClass: color ?? AppColors.blackShadeColor,
      ),
      fontStyle: fontStyle,
      letterSpacing: letterSpacing ?? 0.2,
      height: height,
      decoration: decoration,
      decorationColor: getColorByTheme(
        context: getIt<NavigationService>().getNavigationContext(),
        colorClass: color ?? AppColors.blackShadeColor,
      ),
      wordSpacing: wordSpacing,
      fontFamily: isEnglish ? (fontFamily ?? 'Poppins') : 'Kalimati',
    );
  }
}
