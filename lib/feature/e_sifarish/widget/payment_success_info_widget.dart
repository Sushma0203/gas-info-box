import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:lottie/lottie.dart';

class PaymentData {
  final String amount;
  final String referenceId;
  final String paymentMethod;
  final String paymentTime;
  final String? msg;

  PaymentData({
    required this.amount,
    required this.referenceId,
    required this.paymentMethod,
    required this.paymentTime,
    this.msg,
  });
}

class PaymentSuccessInfoWidget extends StatelessWidget {
  final PaymentData? paymentData;
  const PaymentSuccessInfoWidget({
    super.key,
    this.paymentData,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Lottie.asset(
          AssetSource.paymentSuccess1Animation,
          width: 200.w,
          alignment: Alignment.center,
          fit: BoxFit.fill,
          repeat: false,
        ),
        TextWidget(
          paymentData?.msg ?? 'Payment Successful',
          textType: TextTypeConstants.subTitle,
        ),
        10.verticalSpace,
        ScreenPadding(
          child: Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: AppColors.greyColor.lightModeColor,
            ),
            child: Column(
              children: [
                _buildRow(
                  label: 'Amount',
                  value: paymentData!.amount,
                  valueTextTypeConstants: TextTypeConstants.title,
                ),
                5.verticalSpace,
                _buildRow(
                  label: 'Reference ID',
                  value: paymentData?.referenceId,
                  valueTextTypeConstants: TextTypeConstants.subTitle,
                ),
                5.verticalSpace,
                _buildRow(
                  label: 'Payment Method',
                  value: '${paymentData?.paymentMethod}',
                  valueTextTypeConstants: TextTypeConstants.subTitle,
                ),
                5.verticalSpace,
                _buildRow(
                  label: 'Payment Time',
                  value: paymentData?.paymentTime,
                  valueTextTypeConstants: TextTypeConstants.subTitle,
                ),
                5.verticalSpace,
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildRow({
  required String label,
  required String? value,
  TextTypeConstants? labelTextTypeConstants,
  TextTypeConstants? valueTextTypeConstants,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      TextWidget(
        label,
        textType: labelTextTypeConstants ?? TextTypeConstants.normal,
      ),
      TextWidget(
        value ?? '',
        textType: valueTextTypeConstants ?? TextTypeConstants.normal,
      ),
    ],
  ).visible(value != null);
}
