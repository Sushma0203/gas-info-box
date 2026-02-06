import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:hugeicons/hugeicons.dart';
// Import your HugeIcons and AppColors files as needed

class HugeIconWidget extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final double size;

  const HugeIconWidget({
    Key? key,
    required this.icon,
    this.color,
    this.size = 20.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return HugeIcon(
      icon: icon,
      color: color ?? AppColors.primaryColor.lightModeColor,
      size: size,
    );
  }
}
