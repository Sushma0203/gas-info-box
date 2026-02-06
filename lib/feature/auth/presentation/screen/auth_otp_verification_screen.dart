import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_otp_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_otp_verify_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/count_down_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:pinput/pinput.dart';
import 'package:sms_autofill/sms_autofill.dart';

class AuthOtpVerificationScreenArguments {
  final String mobileNumber;

  final bool isFromForgotPass;

  AuthOtpVerificationScreenArguments({
    required this.mobileNumber,
    this.isFromForgotPass = false,
  });
}

class AuthOtpVerificationScreen extends StatefulWidget {
  final AuthOtpVerificationScreenArguments? args;
  const AuthOtpVerificationScreen({super.key, this.args});

  @override
  State<AuthOtpVerificationScreen> createState() =>
      _AuthOtpVerificationScreenState();
}

class _AuthOtpVerificationScreenState extends State<AuthOtpVerificationScreen> {
  //formkey
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  //otp pin controller
  final TextEditingController _otpPinController = TextEditingController();
  Timer? _resendTimer;
  int _start = 30;
  bool _canResend = false;
  int tapCount = 1;

  @override
  void initState() {
    if (widget.args?.isFromForgotPass ?? false) {
      // If the screen is opened from forgot password, send OTP
      context.read<AuthOtpCubit>().sendOtp(
            mobileNumber: widget.args?.mobileNumber ?? '',
          );
    }

    listenForOtp();
    super.initState();
  }

  void _startResendTimer() {
    _start = 30;
    _canResend = false;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
        setState(() => _canResend = true);
      } else {
        setState(() => _start--);
      }
    });
  }

  Future<void> listenForOtp() async {
    await SmsAutoFill().listenForCode();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    SmsAutoFill().unregisterListener();
    _otpPinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (bool isPopInvoked, _) {
        if (isPopInvoked) {
          showCustomDialog(
            context: context,
            title: 'पुष्टिकरण',
            dialogType: DialogType.confirmation,
            description: ' के तपाईँ वास्तवमै जान्न चाहानुहुन्छ?',
            onConfirm: () {
              Navigator.pop(context);
            },
          );
        }
      },
      child: Scaffold(
        appBar: AppbarWidget(
          showBackButton: false,
          title: 'OTP प्रमाणीकरण',
          showCustomBackButton: true,
          backButttonPress: () {
            showCustomDialog(
              context: context,
              title: 'पुष्टिकरण',
              dialogType: DialogType.confirmation,
              description: ' के तपाईँ वास्तवमै जान्न चाहानुहुन्छ?',
              onConfirm: () {
                Navigator.pop(context);
              },
            );
          },
        ),
        body: Center(
          child: ScreenPadding(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    90.verticalSpace,
                    SvgImageRenderWidget(
                      svgImagePath:
                          AssetSource.defaultAssetsSource.otpVerificationSvg,
                      height: 250.h,
                      width: 250.w,
                    ),
                    const TextWidget(
                      'कृपया तपाईंको दर्ता गरिएको मोबाइल नम्बरमा पठाइएको OTP प्रविष्ट गर्नुहोस्।',
                      textAlign: TextAlign.center,
                    ).padHorizontal(horizontal: 35.w),
                    const SizedBox(height: 20),
                    PinFieldAutoFill(
                      controller: _otpPinController,
                      enableInteractiveSelection: false,
                      decoration: BoxLooseDecoration(
                        textStyle:
                            const TextStyle(fontSize: 20, color: Colors.black),
                        strokeColorBuilder: FixedColorBuilder(
                            AppColors.greyColor.lightModeColor),
                      ),
                      // currentCode: code,
                      codeLength: 4, // Adjust the length as per your OTP
                      // validator: (pin) {
                      //   // Validate the OTP input
                      //   if (pin == null || pin.length < 4) {
                      //     return 'OTP must be 4 digits';
                      //   }
                      //   return null;
                      // },
                      onCodeChanged: (pin) {
                        // Handle OTP input completion
                        print('Entered OTP: $pin');
                      },
                    ),
                    SizedBox(height: 30.h),
                    BlocBuilder<AuthOtpVerifyCubit, AbsNormalState>(
                      builder: (context, state) {
                        return ErrorApiMsgWidget(
                          absState: state,
                          bottomSpacing: 10.h,
                        );
                      },
                    ),
                    10.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextWidget(
                          'OTP पुन: पठाउनको लागि ',
                          color: AppColors.greyColor,
                        ),
                        BlocListener<AuthOtpCubit, AbsNormalState>(
                          listener: (context, state) {
                            if (state.absNormalStatus ==
                                AbsNormalStatus.success) {
                              setState(() {});

                              showSuccessToast(
                                  message:
                                      'OTP पुन: पठाइएको छ। कृपया जाँच गर्नुहोस्।');
                            } else if (state.absNormalStatus ==
                                AbsNormalStatus.error) {
                              showErrorToast(
                                  message: state.failure?.message ??
                                      'OTP पुन: पठाउन असफल भयो।');
                            }
                          },
                          child: TextButton(
                            onPressed: tapCount != 0
                                ? null
                                : () async {
                                    tapCount = tapCount + 1;

                                    final signcode =
                                        await SmsAutoFill().getAppSignature;
                                    await listenForOtp();
                                    context.read<AuthOtpCubit>().sendOtp(
                                          mobileNumber:
                                              '${widget.args?.mobileNumber}',
                                        );
                                  },
                            child: TextWidget('Resend',
                                textType: TextTypeConstants.subTitle,
                                color: tapCount != 0
                                    ? AppColors.greyColor
                                    : AppColors.primaryColor),
                          ),
                        ),
                        if (tapCount == 1)
                          CountDownTimer(
                              secondsRemaining: 90,
                              countDownTimerStyle: TextStyle(
                                  color: AppColors.errorColor.lightModeColor),
                              whenTimeExpires: () {
                                setState(() {
                                  tapCount = 0;
                                });
                              })
                      ],
                    ),
                    BlocBuilder<AuthOtpVerifyCubit, AbsNormalState>(
                      builder: (context, state) {
                        return ButtonWidget(
                          title: 'प्रमाणित गर्नुहोस्',
                          absStatus: state.absNormalStatus,
                          onTap: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              if (widget.args?.isFromForgotPass ?? false) {
                                context
                                    .read<AuthOtpVerifyCubit>()
                                    .forgetPassOtpVerify(
                                      isToRefresh: true,
                                      otp: _otpPinController.text,
                                      mobileNumber:
                                          widget.args?.mobileNumber ?? '',
                                    );
                              } else {
                                context.read<AuthOtpVerifyCubit>().otpVerify(
                                      isToRefresh: true,
                                      otp: _otpPinController.text,
                                      mobileNumber:
                                          widget.args?.mobileNumber ?? '',
                                    );
                              }
                            }
                          },
                        );
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
