import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';

enum UpdateOption { mobile, email }

class UpdateMobileOrEmailScreen extends StatelessWidget {
  UpdateMobileOrEmailScreen({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final selectedOption = ValueNotifier<UpdateOption?>(null);

    final controller = TextEditingController();

    void onSelectOption(UpdateOption option) {
      selectedOption.value = option;
      controller.clear();
    }

    void onSubmit() {
      showToast(
        message:
            '${selectedOption.value == UpdateOption.mobile ? "Mobile" : "Email"} updated to ${controller.text}',
      );
    }

    return Scaffold(
      appBar: AppbarWidget(title: "Update Contact"),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                "तपाईं के अपडेट गर्न चाहनुहुन्छ?",
                textType: TextTypeConstants.custom,
                textOptions:
                    TextOptions(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),

              // Radio buttons
              ValueListenableBuilder<UpdateOption?>(
                valueListenable: selectedOption,
                builder: (context, value, _) {
                  return Column(
                    children: [
                      RadioListTile<UpdateOption>(
                        title: const Text("मोबाइल नम्बर"),
                        value: UpdateOption.mobile,
                        groupValue: value,
                        onChanged: (v) => onSelectOption(v!),
                      ),
                      RadioListTile<UpdateOption>(
                        title: const Text("इमेल ठेगाना"),
                        value: UpdateOption.email,
                        groupValue: value,
                        onChanged: (v) => onSelectOption(v!),
                      ),
                    ],
                  );
                },
              ),

              // TextField
              ValueListenableBuilder<UpdateOption?>(
                valueListenable: selectedOption,
                builder: (context, option, _) {
                  if (option == null) return const SizedBox();
                  return Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: TextFormField(
                      onTapOutside: (event) =>
                          FocusManager.instance.primaryFocus?.unfocus(),
                      validator: (value) {
                        if (option == UpdateOption.email) {
                          return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                  .hasMatch(value ?? "")
                              ? ""
                              : "अमान्य इमेल";
                        } else {
                          return RegExp(r'^9\d{9}$').hasMatch(value ?? "")
                              ? ""
                              : "Iअमान्य मोबाइल नम्बर";
                        }
                      },
                      maxLength: (option == UpdateOption.mobile) ? 10 : null,
                      buildCounter: (
                        BuildContext context, {
                        required int currentLength,
                        required bool isFocused,
                        required int? maxLength,
                      }) =>
                          null,
                      controller: controller,
                      keyboardType: option == UpdateOption.mobile
                          ? TextInputType.number
                          : TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: option == UpdateOption.mobile
                            ? "मोबाइल नम्बर लेख्नुहोस्"
                            : "इमेल ठेगाना लेख्नुहोस्",
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  );
                },
              ),
              20.verticalSpace,
              // Submit button
              ValueListenableBuilder(
                  valueListenable: selectedOption,
                  builder: (_, selectedOpt, __) {
                    return selectedOpt != null
                        ? ButtonWidget(
                            title: 'बुझाउनुहोस्',
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                onSubmit();
                              }
                            },
                          )
                        : SizedBox.shrink();
                  })
            ],
          ),
        ),
      ),
    );
  }
}
