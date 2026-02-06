import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dto.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_login_cubit.dart';

class AuthLoginScreen extends StatefulWidget {
  const AuthLoginScreen({super.key});

  @override
  State<AuthLoginScreen> createState() => _AuthLoginScreenState();
}

class _AuthLoginScreenState extends State<AuthLoginScreen> {
  final TextEditingController _username = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    getIt<AuthLoginCubit>().resetState();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Header with logo and title
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.lightModeColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30.r),
                      bottomRight: Radius.circular(30.r),
                    ),
                  ),
                  width: double.infinity,
                  child: Column(
                    children: [
                      60.verticalSpace,
                      Image.asset(
                        AssetSource.appIconPng, // Replace with your logo asset
                        height: 90.h,
                      ),
                      15.verticalSpace,
                      TextWidget(
                        'गोकर्णेश्वर नगरपालिका',
                        textType: TextTypeConstants.custom,
                        color: AppColors.whiteColor,
                        textOptions: TextOptions(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      10.verticalSpace,
                      TextWidget(
                        'सेवा सूचना प्रणाली',
                        textType: TextTypeConstants.custom,
                        color: AppColors.whiteColor,
                        textOptions: TextOptions(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      10.verticalSpace,
                    ],
                  ),
                ),
                SizedBox(height: 30.h),
                // Login form
                Form(
                  key: _formKey,
                  child: ScreenPadding(
                    child: Column(
                      children: [
                        TextWidget(
                          'सेवा प्रयोग गर्न, कृपया लगइन गर्नुहोस् ।',
                          textType: TextTypeConstants.custom,
                          color: AppColors.primaryColor,
                          textOptions: TextOptions(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        20.verticalSpace,
                        TextFieldWidget(
                          controller: _username,
                          hintText: 'प्रयोगकर्ताको ईमेल वा मोबाइल नं.',
                          prefixIcon: Icon(
                            Icons.email,
                            color: AppColors.primaryColor.lightModeColor,
                          ),
                          onChanged: (val) {
                            getIt<AuthLoginCubit>().resetState();
                          },
                        ),
                        SizedBox(height: 20.h),
                        TextFieldWidget(
                          controller: _pass,
                          isPassword: true,
                          hintText: 'पासवर्ड',
                          validator: FormValidator.fieldRequireValidator,
                          prefixIcon: Icon(
                            Icons.lock,
                            color: AppColors.primaryColor.lightModeColor,
                          ),
                          onChanged: (val) {
                            getIt<AuthLoginCubit>().resetState();
                          },
                        ),
                        SizedBox(height: 10.h),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextWidget(
                            'पासवर्ड बिर्सनुभयो?',
                            color: AppColors.errorColor,
                            textType: TextTypeConstants.custom,
                            textOptions: TextOptions(
                              fontSize: 14.sp,
                              decoration: TextDecoration.underline,
                            ),
                          ).onTap(() {
                            getIt<NavigationService>().pushNamed(
                              RouteName.forgotPasswordScreenRoute,
                            );
                            // Handle forgot password
                          }),
                        ),
                        BlocBuilder<AuthLoginCubit, AbsNormalState>(
                          builder: (context, state) {
                            return ErrorApiMsgWidget(
                              absState: state,
                            ).padTop(top: 10.h);
                          },
                        ),
                        SizedBox(height: 30.h),
                        BlocBuilder<AuthLoginCubit, AbsNormalState>(
                          builder: (context, state) {
                            return ButtonWidget(
                              absStatus: state.absNormalStatus,
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  getIt<AuthLoginCubit>().loginApi(
                                    isToRefresh: true,
                                    dto: AuthDto(
                                      username: _username.text,
                                      password: _pass.text,
                                    ),
                                    password: _pass.text,
                                  );
                                }
                              },
                              title: 'लग-इन',
                            );
                          },
                        ),
                        SizedBox(height: 20.h),
                        Divider(),
                        SizedBox(height: 10.h),
                        TextWidget(
                          'नयाँ प्रयोगकर्ताको लागि',
                          textType: TextTypeConstants.custom,
                          color: AppColors.primaryColor,
                          textOptions: TextOptions(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                        ).onTap(() {
                          getIt<NavigationService>().pushNamed(
                            RouteName.registerScreenRoute,
                          );
                        }),
                        SizedBox(height: 10.h),
                        OutlinedButton(
                          onPressed: () {
                            getIt<NavigationService>().pushNamed(
                              RouteName.registerScreenRoute,
                            );
                          },
                          child: TextWidget('दर्ता फाराम'),
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 40.h,
              left: 20.w,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
