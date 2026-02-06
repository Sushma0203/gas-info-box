import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';

class ViewAllWidget extends StatelessWidget {
  final void Function() onTap;
  final String title;
  final bool isToDisplayViewAll;
  final Widget? titleWidget;

  const ViewAllWidget({
    super.key,
    required this.onTap,
    required this.title,
    this.isToDisplayViewAll = true,
    this.titleWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isToDisplayViewAll
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.start,
      children: <Widget>[
        titleWidget != null
            ? titleWidget!
            : TextWidget(
                title,
                textType: TextTypeConstants.title,
              ),
        if (isToDisplayViewAll)
          TextWidget(
            l10.view_all,
            color: AppColors.blackColor,
            textType: TextTypeConstants.custom,
            textOptions: TextOptions(
              decoration: titleWidget != null ? null : TextDecoration.underline,
            ),
          ).onTap(() => onTap()),
      ],
    );
  }
}
