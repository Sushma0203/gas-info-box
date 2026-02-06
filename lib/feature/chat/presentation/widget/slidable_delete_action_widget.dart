import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class SlidableDeleteActionWidget extends StatelessWidget {
  const SlidableDeleteActionWidget({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      height: 40.h,
      width: 40.w,
      decoration: BoxDecoration(
          shape: BoxShape.circle, color: AppColors.errorColor.lightModeColor),
      child: InkWell(
        onTap: onTap,
        child: IconButton(
          icon: Icon(
            Icons.delete,
            size: 21.r,
            color: AppColors.whiteColor.lightModeColor,
          ),
          onPressed: onTap,
        ),
        // SvgPicture.asset(
        //   Icons.delete,
        //   height: 20.w,
        //   width: 20.w,
        //   color: AppColors.whiteColor,
        // ),
      ),
    );
  }
}
