import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/info_message/info_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_forgot_pass_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_login_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';

class AuthForgetPasswordScreen extends StatefulWidget {
  const AuthForgetPasswordScreen({super.key});

  @override
  State<AuthForgetPasswordScreen> createState() =>
      _AuthForgetPasswordScreenState();
}

class _AuthForgetPasswordScreenState extends State<AuthForgetPasswordScreen> {
  //mobile number
  final TextEditingController _mobileNumberController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'पासवर्ड बिर्सनु भयो ?',
      ),
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  AssetSource.appIconPng,
                ),

                // add clear message regarding to enter mobile number where otp will be sent and after that verify otp

                InfoViewWidget(
                    msg:
                        'Please enter your mobile number. We will send a 6-digit OTP to verify your identity.After receiving the OTP, enter it below to continue.'),
                10.verticalSpace,
                TextFieldWidget(
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  hintText: 'मोबाइल नम्बर',
                  controller: _mobileNumberController,
                ),
              ],
            ),
            15.verticalSpace,
            BlocBuilder<AuthForgotPassCubit, AbsNormalState>(
              builder: (context, state) {
                return ErrorApiMsgWidget(
                  absState: state,
                  bottomSpacing: 10.h,
                );
              },
            ),
            BlocBuilder<AuthForgotPassCubit, AbsNormalState>(
              builder: (context, state) {
                return ButtonWidget(
                  height: 48.h,
                  absStatus: state.absNormalStatus,
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<AuthForgotPassCubit>().forgotPassword(
                            mobileNumber: _mobileNumberController.text,
                            isToRefresh: true,
                          );
                    }
                  },
                  title: 'अगाडि बढ्नुहोस्',
                );
              },
            ),
          ],
        ).padAll(
          value: 24.w,
        ),
      ),
    );
  }
}
