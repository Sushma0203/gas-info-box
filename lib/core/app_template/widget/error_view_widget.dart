import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';

class ErrorViewWidget extends StatelessWidget {
  final void Function() onRetry;

  const ErrorViewWidget({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        20.verticalSpace,
        Icon(
          Icons.error,
          size: 30.sp,
        ),
        20.verticalSpace,
        const TextWidget(
          'Something went wrong.',
        ),
        5.verticalSpace,
        const TextWidget(
          "We're currently experiencing some technical delays. Please try again soon.",
          textAlign: TextAlign.center,
        ),
        10.verticalSpace,
        ButtonWidget(
          title: 'Retry',
          onTap: onRetry,
          width: 100.w,
          height: 30.h,
          padding: EdgeInsets.zero,
        ),
      ],
    );
  }
}
