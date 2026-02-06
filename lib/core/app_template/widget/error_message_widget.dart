import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

class ErrorApiMsgWidget extends StatelessWidget {
  final AbsNormalState? absState;
  final int? statusCode;
  final double? bottomSpacing;
  final double? topSpacing;
  final String? defaultMessage;
  // fi

  const ErrorApiMsgWidget({
    super.key,
    this.statusCode,
    this.topSpacing,
    this.bottomSpacing,
    this.absState,
    this.defaultMessage,
  });

  @override
  Widget build(BuildContext context) {
    int? code;
    String? message;
    Map<String, dynamic> errorData = <String, dynamic>{};
    if (absState?.data != null &&
        absState!.data is Map &&
        Map<String, dynamic>.of(absState!.data).isNotEmpty) {
      errorData = Map<String, dynamic>.of(absState!.data);
    }
    return absState?.absNormalStatus != AbsNormalStatus.error &&
            (defaultMessage?.isEmpty ?? true)
        ? const SizedBox.shrink()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: topSpacing,
              ),
              Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: getColorByTheme(
                    context: context,
                    colorClass: AppColors.errorColor,
                  ).withAlpha(50),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.error,
                      color: getColorByTheme(
                        context: context,
                        colorClass: AppColors.errorColor,
                      ),
                    ),
                    Expanded(
                      child: TextWidget(
                        defaultMessage ??
                            message ??
                            absState?.failure?.message ??
                            '',
                        color: AppColors.errorColor,
                      ).padAll(),
                    ),
                  ],
                ).padHorizontal(
                  horizontal: 10.w,
                ),
              ),
              SizedBox(
                height: bottomSpacing,
              ),
            ],
          );
  }
}
