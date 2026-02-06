import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/extension/font_style_extension.dart';

enum TextTypeConstants {
  normal,
  title,
  subTitle,
  heading,
  subHeading,
  display,
  custom,
  description,
}

class TextOptions {
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final double? height;
  final double? letterSpacing;
  final TextDecoration? decoration;
  final String? fontFamily;
  TextOptions({
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.height,
    this.letterSpacing,
    this.decoration = TextDecoration.none,
    this.fontFamily,
  });
}

class TextWidget extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextTypeConstants? textType;
  final TextScaler? textScaler;
  final TextOptions? textOptions;
  final ColorModel? color;
  const TextWidget(
    this.text, {
    super.key,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.textType = TextTypeConstants.normal,
    this.textScaler,
    this.color,
    this.textOptions,
  }) : assert(
          (textType == TextTypeConstants.custom || textOptions == null),
          'Only TextTypeConstants.custom textype can use text option styling for text widget',
        );

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getTheme(context: context, textType: textType),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      textScaler: textScaler,
    );
  }

  TextStyle getTheme(
      {required BuildContext context, TextTypeConstants? textType}) {
    switch (textType) {
      case TextTypeConstants.title:
        return context.getFontStyle(
          fontSize: 16.5.sp,
          fontWeight: FontWeight.w500,
          color: color,
          letterSpacing: 0.2,
        );
      case TextTypeConstants.subTitle:
        return context.getFontStyle(
          fontSize: 14.5.sp,
          fontWeight: FontWeight.w500,
          color: color,
          letterSpacing: 0.2,
        );

      case TextTypeConstants.heading:
        return context.getFontStyle(
          fontSize: 20.5.sp,
          fontWeight: FontWeight.w500,
          color: color,
          letterSpacing: 0.2,
        );

      case TextTypeConstants.subHeading:
        return context.getFontStyle(
          fontSize: 18.5.sp,
          fontWeight: FontWeight.w500,
          color: color,
        );

      case TextTypeConstants.display:
        return context.getFontStyle(
          fontSize: 22.5.sp,
          fontWeight: FontWeight.w700,
          color: color,
        );

      case TextTypeConstants.custom:
        return context.getFontStyle(
          decoration: textOptions?.decoration,
          fontSize: textOptions?.fontSize ?? 14.5,
          fontWeight: textOptions?.fontWeight ?? FontWeight.w400,
          color: color,
          height: textOptions?.height,
          letterSpacing: textOptions?.letterSpacing ?? 0.2,
          fontStyle: textOptions?.fontStyle,
          fontFamily: textOptions?.fontFamily,
        );

      case TextTypeConstants.description:
        return context.getFontStyle(
          fontSize: !isEnglish ? 12.sp : 13.sp,
          fontWeight: FontWeight.w400,
          height: 1.8.h,
          color: color ??
              ColorModel(
                  lightModeColor: Color.fromARGB(255, 100, 100, 100),
                  darkModeColor: Color(0xFF444444)),
        );
      case TextTypeConstants.normal:
      default:
        return context.getFontStyle(
          fontSize: 14.5.sp,
          fontWeight: FontWeight.w400,
          color: color,
        );
    }
  }
}
