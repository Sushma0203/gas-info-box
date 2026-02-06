// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/payment_model.dart';
import 'package:gas_flutter/core/app_template/model/payment_type_model.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/app_constants.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_check_payment/sifarish_check_payment_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifarish_payment_model.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/payment_success_info_widget.dart';
import 'package:gas_flutter/feature/payment/payment_service.dart';

class PaymentOptionView extends StatefulWidget {
  final SifarishPaymentModel paymentModel;
  final List<PaymentTypeModel> paymentTypeModel;
  final int appliedSifarishId;

  final ValueNotifier<String> paymentMethod;
  final int height;
  const PaymentOptionView({
    Key? key,
    required this.paymentTypeModel,
    required this.paymentMethod,
    required this.paymentModel,
    required this.appliedSifarishId,
    this.height = 25,
  }) : super(key: key);

  @override
  State<PaymentOptionView> createState() => _PaymentOptionViewState();
}

class _PaymentOptionViewState extends State<PaymentOptionView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        widget.height.verticalSpace,
        Text(
          'Pay With',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 15.sp,
                color: AppColors.blackColor.lightModeColor,
              ),
        ),
        15.verticalSpace,
        ValueListenableBuilder(
            valueListenable: widget.paymentMethod,
            builder: (_, paymentMethod, __) {
              return Row(
                children: [
                  if (widget.paymentTypeModel
                      .any((e) => e.code == AppConstants.esewa)) ...[
                    _buildPaymentCard(
                      context,
                      onTap: () {
                        widget.paymentMethod.value = AppConstants.esewa;
                        // initiateEsewaPayment(
                        //     productPrice: '10',
                        //     onSuccess: (data) {
                        //       showSuccessToast(message: "Successfully Payment");
                        //       context.read<SifarishCheckPaymentBloc>().add(
                        //             SifarishCheckPaymentVerifyEvent(
                        //               appliedSifarishId:
                        //                   widget.appliedSifarishId.toString(),
                        //               refId: data.refId,
                        //               transactionId: widget.paymentModel
                        //                       .paymentTransactionId ??
                        //                   "",
                        //               amount: data.totalAmount,
                        //               eCode: AppConstants.esewa,
                        //             ),
                        //           );
                        //     },
                        //     paymentModel: EsewaPaymentModel(
                        //         productName:
                        //             widget.paymentModel.esewaProductName,
                        //         transactionId:
                        //             widget.paymentModel.paymentTransactionId,
                        //         paymentCredentials: PaymentCredentials(
                        //           esewaCallbackUrl:
                        //               widget.paymentModel.esewaCallbackUrl,
                        //         )));
                      },
                      assetName: AssetSource.appIconPng,
                      isSelected: paymentMethod == AppConstants.esewa,
                    ),
                    20.horizontalSpace,
                  ],
                ],
              );
            }),
      ],
    );
  }

  Widget _buildPaymentCard(BuildContext context,
      {required VoidCallback onTap,
      required String assetName,
      bool isSelected = false}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.05),
              blurRadius: 16.0,
              spreadRadius: 2.0,
              offset: Offset(5, 5),
            ),
          ],
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor.lightModeColor
                : Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(5.0),
          color: Theme.of(context).cardColor,
        ),
        child: Image.asset(
          assetName,
          height: 50.h,
          width: 70.w,
        ),
      ),
    );
  }
}
