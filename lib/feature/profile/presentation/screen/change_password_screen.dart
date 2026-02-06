import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/asset_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/change_password_cubit.dart';

class ChangePassArg {
  final String? mobileNumber;

  final bool isFromForgetPass;

  final String? otp;

  ChangePassArg({this.mobileNumber, this.isFromForgetPass = false, this.otp});
}

class ChangePasswordScreen extends StatefulWidget {
  final ChangePassArg? args;
  const ChangePasswordScreen({super.key, this.args});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'पासवर्ड परिवर्तन गर्नुहोस्',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AssetRendererWidget(
                  asset: AssetSource.appIconPng,
                  height: 120.h,
                ).center(),
                10.verticalSpace,
                if (!(widget.args?.isFromForgetPass ?? false)) ...{
                  ChangePassTextField(
                    controller: _currentPasswordController,
                    labelText: 'हालको पासवर्ड',
                    validator: FormValidator.validatePassword,
                  ),
                  15.verticalSpace,
                },
                ChangePassTextField(
                  controller: _newPasswordController,
                  labelText: 'नयाँ पासवर्ड',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'कृपया नयाँ पासवर्ड प्रविष्ट गर्नुहोस्।';
                    }
                    if (value.length < 6) {
                      return 'पासवर्ड कम्तिमा ६ वर्ण लामो हुनुपर्छ।';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                ChangePassTextField(
                  controller: _confirmPasswordController,
                  labelText: 'पासवर्ड पुष्टि गर्नुहोस्',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'कृपया आफ्नो पासवर्ड पुष्टि गर्नुहोस्।';
                    }
                    if (value != _newPasswordController.text) {
                      return 'पासवर्डहरू मेल खाँदैनन्।';
                    }
                    return null;
                  },
                ),
                24.verticalSpace,
                BlocBuilder<ChangePasswordCubit, AbsNormalState>(
                  builder: (context, state) {
                    return ErrorApiMsgWidget(
                      absState: state,
                      bottomSpacing: 10.h,
                    );
                  },
                ),
                BlocBuilder<ChangePasswordCubit, AbsNormalState>(
                  builder: (context, state) {
                    return ButtonWidget(
                      absStatus: state.absNormalStatus,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<ChangePasswordCubit>().changePass(
                                isFromForgetPass:
                                    widget.args?.isFromForgetPass ?? false,
                                oldPassword: _currentPasswordController.text,
                                newPassword: _newPasswordController.text,
                                mobileNumber: widget.args?.mobileNumber,
                                otp: widget.args?.otp,
                              );
                        }
                      },
                      title: 'पेश गर्नुहोस्',
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}

class ChangePassTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String? Function(String?)? validator;

  const ChangePassTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFieldWidget(
      labelText: labelText,
      controller: controller,
      obscureText: true,
      validator: validator,
    );
  }
}
