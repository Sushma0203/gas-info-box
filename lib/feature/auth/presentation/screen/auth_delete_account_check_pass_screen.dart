import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/info_message/info_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_delete_check_pass_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_forgot_pass_cubit.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_login_cubit.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/account_deletion_cubit.dart';
import 'package:network_service/network/constant/shared_prefs_key.dart';

class AuthDeleteAccountCheckPassScreen extends StatefulWidget {
  const AuthDeleteAccountCheckPassScreen({super.key});

  @override
  State<AuthDeleteAccountCheckPassScreen> createState() =>
      _AuthDeleteAccountCheckPassScreenState();
}

class _AuthDeleteAccountCheckPassScreenState
    extends State<AuthDeleteAccountCheckPassScreen> {
  //mobile number
  final TextEditingController _passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: 'खाता मेटाउनुहोस्',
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
                    maxLines: 7,
                    msg:
                        'कृपया पासवर्ड पुनः प्रमाणित गर्नुहोस् \nतपाईंको खाता मेटाउने कार्य अघि बढाउनुभन्दा पहिले, तपाईंले आफ्नो पासवर्ड पुनः प्रविष्ट गरेर प्रमाणित गर्नुपर्नेछ। \nयो सुरक्षाका लागि अनिवार्य प्रक्रिया हो जसले सुनिश्चित गर्छ कि तपाईं नै खाता हटाउने कार्य गरिरहनु भएको हो।'),
                10.verticalSpace,
                TextFieldWidget(
                  hintText: 'पासवर्ड',
                  controller: _passwordController,
                ),
              ],
            ),
            15.verticalSpace,
            BlocBuilder<AccountDeletionCubit, AbsNormalState>(
              builder: (context, state) {
                return ErrorApiMsgWidget(
                  absState: state,
                  bottomSpacing: 10.h,
                );
              },
            ),
            BlocBuilder<AccountDeletionCubit, AbsNormalState>(
              builder: (context, state) {
                return ButtonWidget(
                  height: 48.h,
                  absStatus: state.absNormalStatus,
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      String? currentPass =
                          getString(key: SharedPrefsKeys.currentPassword);
                      if (currentPass != null && currentPass.isNotEmpty) {
                        if (currentPass != _passwordController.text) {
                          showErrorToast(
                            message:
                                'पासवर्ड मिलेन। कृपया पुनः प्रयास गर्नुहोस्।',
                          );
                        } else {
                          showCustomDialog(
                            context: getIt<NavigationService>()
                                .getNavigationContext(),
                            title: "Are you sure?",
                            description:
                                "Do you really want to proceed to Delete Account?",
                            dialogType: DialogType.confirmation,
                            onConfirm: () {
                              context
                                  .read<AccountDeletionCubit>()
                                  .deleteAccount();
                            },
                            onCancel: () => print("Cancelled"),
                          );
                        }
                      }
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
