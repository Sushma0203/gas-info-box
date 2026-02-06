// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/payment_type_model.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/key_value_pair_widget.dart';
import 'package:gas_flutter/core/app_template/widget/no_data_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/common/abs/abs_normal_state.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_check_payment/sifarish_check_payment_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/payment_success_info_widget.dart';
import 'package:gas_flutter/feature/payment/payment_option_view.dart';
import 'package:lottie/lottie.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../bloc/sifarish_detail/sifarish_detail_bloc.dart';

class SifarishPaymentModel {
  final int sifarishId;
  final int wardId;
  Map sifarishRateInfo;
  String? totalSifarishRate;

  SifarishPaymentModel({
    required this.sifarishId,
    this.totalSifarishRate,
    required this.wardId,
    required this.sifarishRateInfo,
  });
}

class SifarishPaymentScreen extends StatefulWidget {
  final SifarishPaymentModel paymentModel;
  const SifarishPaymentScreen({
    Key? key,
    required this.paymentModel,
  }) : super(key: key);

  @override
  State<SifarishPaymentScreen> createState() => _SifarishPaymentScreenState();
}

class _SifarishPaymentScreenState extends State<SifarishPaymentScreen> {
  final ValueNotifier<String> _paymentMethod = ValueNotifier<String>("");

  @override
  void initState() {
    print('Sifarish ID: ${widget.paymentModel.sifarishId}');
    _fetchData();
    super.initState();
  }

  void _fetchData() {
    context.read<SifarishCheckPaymentBloc>().add(SifarishCheckPaymentCheckEvent(
        appliedSifarishId: widget.paymentModel.sifarishId.toString(),
        wardNo: widget.paymentModel.wardId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: "Payment Detail",
        showBackButton: true,
        showNotification: false,
      ),
      body:
          BlocConsumer<SifarishCheckPaymentBloc, SifarishCheckPaymentStateImpl>(
        listener: (context, state) {
          if (state.paymentVerifyState.absNormalStatus ==
              AbsNormalStatus.success) {
            getIt<SifarishDetailBloc>().add(FetchSifarishDetailEvent(
                id: widget.paymentModel.sifarishId.toString()));
          }
        },
        builder: (context, state) {
          if (state.paymentVerifyState.absNormalStatus ==
              AbsNormalStatus.loading) {
            return CircularProgressIndicator();
          } else if (state.paymentVerifyState.absNormalStatus ==
              AbsNormalStatus.success) {
            return Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  PaymentSuccessInfoWidget(
                    paymentData: PaymentData(
                      amount: widget.paymentModel.totalSifarishRate ?? '',
                      referenceId:
                          state.paymentVerifyState.data?.referenceId ?? '',
                      paymentMethod:
                          state.paymentVerifyState.data?.paymentMethod ?? '',
                      paymentTime:
                          state.paymentVerifyState.data?.paymentTime ?? '',
                      msg: 'Payment Successful',
                    ),
                  ),
                ],
              ),
            );
          } else if (state.paymentVerifyState.absNormalStatus ==
              AbsNormalStatus.error) {
            return Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Lottie.asset(
                    AssetSource.paymentFailed1Animation,
                    width: 200.w,
                    height: 200.w,
                    alignment: Alignment.center,
                    fit: BoxFit.fill,
                    repeat: false,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'Payment Failed!',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        fontSize: 24.sp,
                        color: AppColors.blackColor.lightModeColor),
                  ),
                ],
              ),
            );
          } else if (state.paymentCheckState.absNormalStatus ==
                  AbsNormalStatus.initial ||
              state.paymentCheckState.absNormalStatus ==
                  AbsNormalStatus.loading) {
            return CircularProgressIndicator();
          } else if (state.paymentCheckState.absNormalStatus ==
                  AbsNormalStatus.success &&
              state.paymentCheckState.data == null) {
            return NoDataFoundWidget();
          } else if (state.paymentCheckState.absNormalStatus ==
                  AbsNormalStatus.success &&
              state.paymentCheckState.data != null) {
            return ScreenPadding(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShadowBorderContainer(
                    child: Column(
                      children: [
                        KeyValuePairWidget(
                            label: 'Sifarish ID',
                            value: widget.paymentModel.sifarishId.toString()),
                        KeyValuePairWidget(
                            label: l10.service,
                            value: state
                                    .paymentCheckState.data?.esewaProductName ??
                                ''),
                        KeyValuePairWidget(
                          label: 'ward',
                          value:
                              (state.paymentCheckState.data?.esewaPaymentWard ??
                                      '')
                                  .toString(),
                        ),
                      ],
                    ),
                  ),
                  10.h.verticalSpace,
                  Text(
                    'Sifarish Rate Info',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  10.h.verticalSpace,
                  ShadowBorderContainer(
                    child: Column(
                      children: [
                        for (var model in widget
                            .paymentModel.sifarishRateInfo.entries) ...{
                          KeyValuePairWidget(
                            label: model.key.replaceAll('_', " "),
                            value: model.value.toString(),
                          ),
                        },
                        4.h.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Text(widget.paymentModel)
                            Text(
                              'Total Sifarish Rate',
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 15.sp),
                            ),
                            Text(
                              (widget.paymentModel.totalSifarishRate ?? '--'),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge!
                                  .copyWith(fontSize: 14.sp),
                              textAlign: TextAlign.end,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  20.verticalSpace,
                  if (state.paymentCheckState.data != null) ...{
                    PaymentOptionView(
                      appliedSifarishId: widget.paymentModel.sifarishId,
                      paymentModel: state.paymentCheckState.data!,
                      paymentMethod: _paymentMethod,
                      paymentTypeModel: [
                        if (state.paymentCheckState.data?.epaycode
                                ?.toLowerCase() ==
                            AppConstants.esewa) ...{
                          PaymentTypeModel(
                            name: "eSewa",
                            code: AppConstants.esewa,
                          ),
                        },
                      ],
                    ),
                  },
                  20.verticalSpace,
                  ValueListenableBuilder(
                      valueListenable: _paymentMethod,
                      builder: (_, paymentMethod, __) {
                        return ButtonWidget(
                          title: l10.proceed,
                          onTap: () {
                            if (paymentMethod != "") {
                              // initiateEsewaPayment(
                              //     productPrice:
                              //         (state.paymentCheckState.data?.amount ?? 10)
                              //             .toString(),
                              //     onSuccess: (data) {
                              //       context
                              //           .read<SifarishCheckPaymentBloc>()
                              //           .add(
                              //             SifarishCheckPaymentVerifyEvent(
                              //               appliedSifarishId: widget
                              //                   .paymentModel.sifarishId
                              //                   .toString(),
                              //               refId: data.refId,
                              //               transactionId: state
                              //                       .paymentCheckState
                              //                       .data
                              //                       ?.paymentTransactionId ??
                              //                   "",
                              //               amount: data.totalAmount,
                              //               eCode: AppConstants.esewa,
                              //             ),
                              //           );
                              //     },
                              //     paymentModel: EsewaPaymentModel(
                              //         productName: state.paymentCheckState.data
                              //             ?.esewaProductName,
                              //         transactionId: state.paymentCheckState
                              //             .data?.paymentTransactionId,
                              //         paymentCredentials: PaymentCredentials(
                              //           esewaCallbackUrl: state
                              //               .paymentCheckState
                              //               .data
                              //               ?.esewaCallbackUrl,
                              //         )));
                            } else {
                              showToast(message: "Select Payment Method");
                            }
                          },
                        );
                      })
                ],
              ),
            );
          } else if (state.paymentCheckState.absNormalStatus ==
              AbsNormalStatus.error) {
            return ErrorViewWidget(
              onRetry: () {
                _fetchData();
              },
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
