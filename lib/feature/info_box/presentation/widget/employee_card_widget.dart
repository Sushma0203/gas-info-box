import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';

class EmployeeCardWidget extends StatelessWidget {
  final String? name;
  final String? imageUrl;
  final String? designation;
  final String? mobileNumber;
  final bool isFromEmployee;
  final bool showDesignation;
  final double? imageSize;

  const EmployeeCardWidget({
    Key? key,
    this.name,
    this.imageUrl,
    this.mobileNumber,
    this.imageSize,
    this.designation,
    this.isFromEmployee = false,
    this.showDesignation = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 0.35.sw,
      child: Column(
        children: [
          // Avatar

          ImageRendererWidget(
            isCircular: true,
            url: imageUrl,
            height: imageSize ?? 45.h,
            width: imageSize ?? 45.w,
            // placeholder: AssetSource.defaultAssetsSource.userSvg,
          ),

          if (name != null) ...{
            2.verticalSpace,
            TextWidget(
              name ?? '',
              textType: TextTypeConstants.custom,
              textOptions: TextOptions(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            2.verticalSpace,
          },
          if (mobileNumber != null) ...{
            TextWidget(
              mobileNumber ?? '',
              textType: TextTypeConstants.description,
              textAlign: TextAlign.center,
            ),
            2.verticalSpace,
          },

          if (designation != null && showDesignation) ...{
            TextWidget(
              designation ?? '',
              textType: TextTypeConstants.description,
              textAlign: TextAlign.center,
            ),
          },
        ],
      ),
    );
  }

  Widget _buildTag(String text, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(fontSize: 12, color: color),
          ),
        ],
      ),
    );
  }
}
