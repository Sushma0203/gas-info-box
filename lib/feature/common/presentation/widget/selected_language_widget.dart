import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/language_cubit.dart';

class SelectedLanguageWidget extends StatelessWidget {
  const SelectedLanguageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, bool>(
      builder: (context, isEnglish) {
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: 6.w,
            vertical: 4.h,
          ),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.r),
              border: Border.all(
                width: 0.5,
                color: getColorByTheme(
                  context: context,
                  colorClass: AppColors.greyColor,
                ),
              )),
          child: TextWidget(
            isEnglish ? 'EN' : 'Ne',
            textType: TextTypeConstants.custom,
            textOptions: TextOptions(
              fontSize: 16.sp,
            ),
          ),
        );
      },
    ).onTap(() {
      getIt<LanguageCubit>().toggleLanguage();
    });
  }
}
