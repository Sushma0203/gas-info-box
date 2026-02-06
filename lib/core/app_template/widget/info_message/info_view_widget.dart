import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';

class InfoViewWidget extends StatelessWidget {
  final String msg;
  final Widget? leading;
  final ColorModel? iconColor;
  final Color? bgColor;
  final Color? borderColor;
  final bool isDismissible;
  final VoidCallback? onDismiss;
  final int? maxLines;

  const InfoViewWidget({
    Key? key,
    required this.msg,
    this.leading,
    this.bgColor,
    this.iconColor,
    this.borderColor,
    this.isDismissible = false,
    this.onDismiss,
    this.maxLines,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color:
            bgColor ?? AppColors.primaryColor.lightModeColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: borderColor ?? AppColors.primaryColor.lightModeColor,
          width: 0.6.w,
        ),
        boxShadow: [],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon Section
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              shape: BoxShape.circle,
              border: Border.all(
                color: (borderColor ?? AppColors.primaryColor.lightModeColor),
                width: 0.5.w,
              ),
            ),
            child: leading ??
                Icon(
                  Icons.info,
                  color: getColorByTheme(
                    context: context,
                    colorClass: AppColors.primaryColor,
                  ),
                ),
          ),

          SizedBox(width: 12.w),

          // Message Section
          Expanded(
            child: TextWidget(
              msg,
              textType: TextTypeConstants.custom,
              color: AppColors.blackColor,
              maxLines: maxLines ?? 3,
              overflow: TextOverflow.ellipsis,
              textOptions: TextOptions(
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Dismiss Icon if required
          if (isDismissible)
            GestureDetector(
              onTap: onDismiss,
              child: Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: Icon(
                  Icons.close,
                  size: 18.r,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
