import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/mixin/media/media_mixin.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';

class FancyUploadAttachmentWidget extends StatelessWidget with MediaMixin {
  final VoidCallback onTap;
  final String? title;
  final String? description;
  FancyUploadAttachmentWidget({
    super.key,
    required this.onTap,
    this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return CardContainerWidget(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            8.verticalSpace,
            Icon(
              Icons.upload_file,
              size: 25.sp,
              color: getColorByTheme(
                context: context,
                colorClass: AppColors.greyColor,
              ),
            ),
            SizedBox(height: 8.h),
            TextWidget(
              title ?? 'आफ्नो फाइल अपलोड गर्न यहाँ क्लिक गर्नुहोस्।',
              textType: TextTypeConstants.subTitle,
            ),
            SizedBox(height: 4.h),
            TextWidget(
              description ?? 'समर्थित ढाँचाहरू: SVG, JPG, PNG, भिडियो',
              textType: TextTypeConstants.description,
            ),
            8.verticalSpace,
          ],
        ),
      ).onTap(
        onTap,
      ),
    );
  }
}
