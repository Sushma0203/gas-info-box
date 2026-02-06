import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class KeyValuePairWidget extends StatelessWidget {
  final String? label;
  final String value;
  final EdgeInsetsGeometry? padding;
  final ColorModel? valueTxtColor;
  final TextOptions? valueTextOptions;
  final TextOptions? keyTextOptions;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;

  const KeyValuePairWidget({
    this.label,
    required this.value,
    this.padding,
    this.valueTxtColor,
    this.valueTextOptions,
    this.keyTextOptions,
    this.mainAxisAlignment,
    this.crossAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.only(top: 2, bottom: 2),
      child: Row(
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: TextWidget(
              '$label:',
              textType: TextTypeConstants.custom,
              textOptions: TextOptions(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
              ),
            ),
          ),
          10.horizontalSpace,
          Flexible(
            child: TextWidget(
              color: valueTxtColor ?? AppColors.blackColor,
              value == '' || value == 'null' || value == '0' ? '' : value,
              textType: TextTypeConstants.custom,
              textOptions: valueTextOptions ??
                  TextOptions(
                    fontWeight: FontWeight.w500,
                  ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
