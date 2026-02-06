import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

class CupertinoSearchFieldWidget extends StatelessWidget {
  const CupertinoSearchFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoSearchTextField(
      decoration: BoxDecoration(
          color: getColorByTheme(
            context: context,
            colorClass: AppColors.whiteColor,
          ),
          border: Border.all(
            width: 0.6,
            color: getColorByTheme(
              context: context,
              colorClass: AppColors.borderColor,
            ),
          ),
          borderRadius: BorderRadius.circular(
            24.r,
          )),
    );
  }
}
