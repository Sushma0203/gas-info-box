import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/utils/form_validator.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/info_message/info_view_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_field_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/size_constants.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';

class MobileNumberInputDialog extends StatefulWidget {
  final Function(String mobileNumber) onSubmit;

  const MobileNumberInputDialog({Key? key, required this.onSubmit})
      : super(key: key);

  @override
  State<MobileNumberInputDialog> createState() =>
      _MobileNumberInputDialogState();
}

class _MobileNumberInputDialogState extends State<MobileNumberInputDialog> {
  final TextEditingController _mobileController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding:
          EdgeInsets.symmetric(horizontal: kDefault10HorizontalSpace),
      titlePadding: EdgeInsets.symmetric(
          horizontal: kDefault10HorizontalSpace, vertical: 15.h),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            'Confirmation',
            textType: TextTypeConstants.title,
          ),
          10.verticalSpace,
          InfoViewWidget(
              msg:
                  'Please provide use your mobile number. We"ll call you for verification purpose'),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Form(
            key: _formKey,
            child: TextFieldWidget(
              hintText: 'Enter mobile number',
              maxLength: 10,
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              validator: FormValidator.validatePhoneNumber,
            ),
          ),
          10.verticalSpace,
        ],
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: ButtonWidget(
                fontColor: AppColors.blackColor,
                isBorderButton: true,
                onTap: () {
                  Navigator.of(context).pop(); // Close dialog
                },
                title: 'Cancel',
              ),
            ),
            10.horizontalSpace,
            Expanded(
              child: ButtonWidget(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    widget.onSubmit(_mobileController.text); // Pass value back

                    getIt<NavigationService>().pop();
                  }
                },
                title: 'Confirm',
              ),
            ),
          ],
        )
      ],
      actionsPadding: EdgeInsets.symmetric(
        horizontal: kDefault10HorizontalSpace,
        vertical: kDefault20VerticalSpace,
      ),
    );
  }
}
