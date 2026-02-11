import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/dropdown_field_widget.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/utils/language_getter.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/media/cubit/media_store_cubit.dart';
import 'package:gas_flutter/core/app_template/widget/screen_padding.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/localization/l10.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_cubit.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/my_profile_state.dart';
import 'package:gas_flutter/feature/profile/presentation/widget/profile_avatar_widget.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nameControllerNepali = TextEditingController();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _gender = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? imagePath;

  @override
  void initState() {
    MyProfileDao? dao = getIt<MyProfileCubit>().state.myProfileState.data;
    _nameController.text = dao?.fullname ?? '';
    _nameControllerNepali.text = dao?.fullnameNe ?? '';
    _emailController.text = dao?.email ?? '';
    _gender.text = dao?.genderId == 1 ? '1' : '2';
    _phoneController.text = dao?.mobileNo ?? '';
    imagePath = dao?.imagePath;
    print('imagePath initState: $imagePath');
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(
        title: isEnglish ? 'Edit Profile' : 'प्रोफाइल सम्पादन गर्नुहोस्',
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: ScreenPadding(
            child: Column(
              children: [
                ProfileAvatarWidget(),
                //      if (imagePath != null)
                // CircleAvatar(
                //   radius: 20,
                //   backgroundImage: FileImage(File(imagePath!)),
                // ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'पूरा नाम (अंग्रेजी)',
                  controller: _nameController,
                  validator: FormValidator.fieldRequireValidator,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'पूरा नाम (नेपाली)',
                  controller: _nameControllerNepali,
                  validator: FormValidator.fieldRequireValidator,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  labelText: 'इमेल',
                  controller: _emailController,
                  validator: FormValidator.validateEmail,
                  // enabled: false,
                ),
                10.verticalSpace,
                TextFieldWidget(
                  enabled: false,
                  labelText: 'मोबाइल नम्बर',
                  controller: _phoneController,
                ),

                10.verticalSpace,

                // gender dropdown
                DropdownFieldWidget<String>(
                  onChanged: (val) {
                    _gender.text = val == 'पुरुष' ? '1' : '2';
                  },
                  items: ['पुरुष', 'महिला'],
                  labelText: 'लिङ्ग',
                  selectedItem: _gender.text.isNotEmpty
                      ? (_gender.text == '1' ? 'पुरुष' : 'महिला')
                      : 'छान्नुहोस्',
                  itemAsString: (val) => val ?? '',
                ),

                20.verticalSpace,
                BlocBuilder<MyProfileCubit, MyProfileState>(
                  builder: (context, state) {
                    return ButtonWidget(
                        absStatus: state.myProfileState.absNormalStatus,
                        title: 'पेश गर्नुहोस्',
                        onTap: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            getIt<MyProfileCubit>().updateProfile(
                              dto: MyProfileDao(
                                // mobileNo: _phoneController.text.trim(),
                                fullname: _nameController.text.trim(),
                                fullnameNe: _nameControllerNepali.text.trim(),
                                genderId: int.tryParse(_gender.text.trim()),
                                email: _emailController.text.trim(),
                                file: context
                                            .read<MediaStoreCubit>()
                                            .state
                                            ?.filePath !=
                                        null
                                    ? File(context
                                        .read<MediaStoreCubit>()
                                        .state!
                                        .filePath!)
                                    : null,
                              ),
                            );
                          }
                        });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
