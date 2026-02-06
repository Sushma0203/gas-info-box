import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class SvgImageRenderWidget extends StatelessWidget {
  final String svgImagePath;
  final double? width;
  final double? height;
  final ColorModel? svgColor;
  final BoxFit? fit;

  const SvgImageRenderWidget({
    super.key,
    required this.svgImagePath,
    this.width,
    this.height,
    this.svgColor,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      svgImagePath,
      width: width ?? 18.w,
      height: height ?? 18.h,
      fit: fit ?? BoxFit.contain,
      theme: SvgTheme(
        currentColor: getColorByTheme(
          context: context,
          colorClass: svgColor ?? AppColors.svgIconColor,
        ),
      ),
    );
  }
}
