import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/custom_checkbox.dart';

class SifarisTermsAndConditionsCheckBox extends StatefulWidget {
  final Function(bool) onChanged;
  const SifarisTermsAndConditionsCheckBox({required this.onChanged, super.key});

  @override
  State<SifarisTermsAndConditionsCheckBox> createState() =>
      _SifarisTermsAndConditionsCheckBoxState();
}

class _SifarisTermsAndConditionsCheckBoxState
    extends State<SifarisTermsAndConditionsCheckBox> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 8.sp),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          CustomCheckBox(
            borderColor: AppColors.darkGreyColor.lightModeColor,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            onChanged: (val) {
              widget.onChanged(val);
            },
          ),
          Expanded(
            child: ShadowBorderContainer(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.sp),
                child: Text(
                  // l10.sifaris_terms(l10.biratnagar_metro),
                  'Standard terms and conditions apply.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.errorColor.lightModeColor,
                      fontSize: 12.sp),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
