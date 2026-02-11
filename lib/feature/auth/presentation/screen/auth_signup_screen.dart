import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/error_message_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dto.dart';
import 'package:gas_flutter/feature/auth/presentation/cubit/auth_signup_cubit.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_dao.dart';
import 'package:gas_flutter/feature/home/presentation/cubit/doit_ward_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/profile_avatar_widget.dart';

class AuthSignupScreen extends StatefulWidget {
  const AuthSignupScreen({super.key});

  @override
  State<AuthSignupScreen> createState() => AuthSignupScreenState();
}

class AuthSignupScreenState extends State<AuthSignupScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _confirmPass = TextEditingController();
  final TextEditingController _mobileNumber = TextEditingController();

  final TextEditingController _pass = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isChecked = false;
  final TextEditingController _gender = TextEditingController();
  final ValueNotifier<WardDao?> _selectedWard = ValueNotifier<WardDao?>(null);

  @override
  void initState() {
    // TODO: implement initState
    getIt<AuthSignUpCubit>().resetState();
    context.read<DoitWardCubit>().fetchWardList(isToRefresh: true);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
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
                    30.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 50.h,
                          width: 50.h,
                        ),
                        TextWidget(
                          isEnglish ? 'Registration Form' : 'दर्ता फाराम',
                          textType: TextTypeConstants.custom,
                          color: AppColors.whiteColor,
                          textOptions: TextOptions(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        BackButton(
                          color: AppColors.whiteColor.lightModeColor,
                        ),
                      ],
                    ),
                    ProfileAvatarWidget(),
                    8.verticalSpace,
                    TextWidget(
                      isEnglish ? 'Pic Upload' : 'फोटो राख्नुहोस्',
                      textType: TextTypeConstants.custom,
                      color: AppColors.whiteColor,
                      textOptions: TextOptions(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    20.verticalSpace,
                  ],
                ),
              ),
              // TextWidget(
              //   l10.login,
              //   textType: TextTypeConstants.custom,
              //   textOptions: TextOptions(
              //     fontSize: 30.sp,
              //     fontWeight: FontWeight.w600,
              //   ),
              // ),
              Column(
                children: [
                  TextFieldWidget(
                    controller: _name,
                    hintText: l10.name,
                    validator: FormValidator.userNameValidator,
                    prefixIcon: Icon(
                      Icons.person,
                      color: AppColors.primaryColor.lightModeColor,
                    ),
                  ),

                  15.verticalSpace,

                  TextFieldWidget(
                    maxLength: 10,
                    controller: _mobileNumber,
                    keyboardType: TextInputType.phone,
                    hintText: l10.mobile_num,
                    validator: FormValidator.validatePhoneNumber,
                    prefixIcon: Icon(
                      Icons.phone,
                      color: AppColors.primaryColor.lightModeColor,
                    ),
                  ),
                  15.verticalSpace,
                  TextFieldWidget(
                    controller: _email,
                    hintText: l10.email,
                    // validator: FormValidator.validateEmail,
                    prefixIcon: Icon(
                      Icons.email,
                      color: AppColors.primaryColor.lightModeColor,
                    ),
                  ),
                  15.verticalSpace,

                  // gender dropdown
                  DropdownFieldWidget<String>(
                    prefixIcon: Icon(
                      Icons.female,
                      color: AppColors.primaryColor.lightModeColor,
                    ),
                    onChanged: (val) {
                      _gender.text = val == 'पुरुष'
                          ? '1'
                          : val == 'अन्य'
                              ? '3'
                              : '2';
                    },
                    items: ['पुरुष', 'महिला', 'अन्य'],
                    hintText: 'लिङ्ग',
                    itemAsString: (val) => val ?? '',
                  ),
                  15.verticalSpace,

                  TextFieldWidget(
                    controller: _pass,
                    isPassword: true,
                    hintText: l10.password,
                    validator: FormValidator.validatePassword,
                    prefixIcon: Icon(
                      Icons.lock,
                      color: AppColors.primaryColor.lightModeColor,
                    ),
                  ),
                  15.verticalSpace,

                  TextFieldWidget(
                    controller: _confirmPass,
                    isPassword: true,
                    hintText: l10.confirm_password,
                    prefixIcon: Icon(
                      Icons.lock,
                      color: AppColors.primaryColor.lightModeColor,
                    ),
                    validator: (val) {
                      return FormValidator.validateConfirmPassword(
                        password: _pass.text,
                        confirmPassword: _confirmPass.text,
                      );
                    },
                  ),

                  10.verticalSpace,
                  BlocBuilder<AuthSignUpCubit, AbsNormalState>(
                    builder: (context, state) {
                      return ErrorApiMsgWidget(
                        absState: state,
                        topSpacing: 10.h,
                        bottomSpacing: 10.h,
                      );
                    },
                  ),
                  CheckboxListTile(
                    title: Text(isEnglish
                        ? 'is Gokarneshwor Resident ?'
                        : 'गोकर्णेश्वर नगरवासी हो?'),
                    value: _isChecked,
                    onChanged: (bool? value) {
                      setState(() {
                        _isChecked = value!;
                      });
                    },
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: AppColors.primaryColor.lightModeColor,
                    checkColor: Colors.white,
                    side: BorderSide(
                      color: AppColors.primaryColor.lightModeColor,
                      width: 2,
                    ),
                  ),
                  if (_isChecked) ...{
                    15.verticalSpace,
                    BlocBuilder<DoitWardCubit, AbsNormalState<List<WardDao>>>(
                      builder: (context, state) {
                        return ValueListenableBuilder(
                            valueListenable: _selectedWard,
                            builder: (context, ward, _) {
                              return DropdownFieldWidget<WardDao>(
                                itemAsString: (p0) =>
                                    p0?.wardNo.toString() ?? '',
                                prefixIcon: Icon(
                                  Icons.location_city,
                                  color: AppColors.primaryColor.lightModeColor,
                                ),
                                hintText: isEnglish ? 'Ward No' : 'वडा नं',
                                selectedItem: ward,
                                items: state.absNormalStatus ==
                                        AbsNormalStatus.success
                                    ? state.data ?? []
                                    : [],
                                onChanged: (value) {
                                  _selectedWard.value = value;
                                },
                              );
                            });
                      },
                    ),
                    15.verticalSpace,
                  },

                  25.verticalSpace,
                  BlocBuilder<AuthSignUpCubit, AbsNormalState>(
                    builder: (context, state) {
                      return ButtonWidget(
                        absStatus: state.absNormalStatus,
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            getIt<AuthSignUpCubit>().signUpApi(
                              isToRefresh: true,
                              dto: AuthDto(
                                wardNo: !_isChecked
                                    ? null
                                    : _selectedWard.value?.wardNo.toString(),
                                gender: _gender.text,
                                name: _name.text,
                                email: _email.text,
                                password: _pass.text,
                                confirmPass: _confirmPass.text,
                                mobileNumber: _mobileNumber.text,
                                file: context
                                            .read<MediaStoreCubit>()
                                            .state
                                            ?.filePath !=
                                        null
                                    ? File(context
                                            .read<MediaStoreCubit>()
                                            .state
                                            ?.filePath ??
                                        '')
                                    : null,
                              ),
                            );
                          }
                        },
                        title: l10.sign_up,
                      );
                    },
                  ),
                  15.verticalSpace,
                ],
              ).padAll(
                value: 20.w,
              )
            ],
          ),
        ),
      ),
    );
  }
}
