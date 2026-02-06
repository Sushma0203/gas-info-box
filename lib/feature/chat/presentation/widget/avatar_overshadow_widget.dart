import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class AvatarContainerOvershadowWidget extends StatelessWidget {
  final Widget child;
  const AvatarContainerOvershadowWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).brightness == Brightness.light
            ? AppColors.greyColor.lightModeColor.withOpacity(0.15)
            : AppColors.blackColor.lightModeColor,
      ),
      padding: EdgeInsets.all(2.w),
      child: child,
    );
  }
}
