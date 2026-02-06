import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class IconRendererWidget extends StatelessWidget {
  final IconData icon;
  final double? size;
  final ColorModel? svgColor;

  const IconRendererWidget({
    super.key,
    required this.icon,
    this.svgColor,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size,
      color: getColorByTheme(
        context: context,
        colorClass: svgColor ?? AppColors.svgIconColor,
      ),
    );
  }
}
