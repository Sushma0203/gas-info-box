import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/localization/l10.dart';

enum DialogType { info, confirmation, error }

void showCustomDialog({
  required BuildContext context,
  String? title,
  String? description,
  DialogType dialogType = DialogType.info,
  VoidCallback? onConfirm,
  VoidCallback? onNavigate,
  VoidCallback? onCancel,
}) {
  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon Based on Dialog Type
              CircleAvatar(
                radius: 30,
                backgroundColor: getColor(dialogType).withOpacity(0.1),
                child: Icon(
                  getIcon(dialogType),
                  size: 40,
                  color: getColor(dialogType),
                ),
              ),
              SizedBox(height: 16),

              // Title
              Text(
                title ?? 'Are you Sure?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),

              // Description
              Text(
                description ?? 'This action cannot be undone',
                style: TextStyle(fontSize: 14, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (dialogType == DialogType.confirmation) ...[
                    ButtonWidget(
                      borderColor: AppColors.errorColor,
                      fontSize: 14.sp,
                      isBorderButton: true,
                      onTap: () {
                        Navigator.pop(context);
                        if (onCancel != null) onCancel();
                      },
                      title: l10.cancel,
                      fontColor: AppColors.errorColor,
                    ),
                  ],
                  15.horizontalSpace,
                  ButtonWidget(
                    fontSize: 14.sp,
                    padding:
                        EdgeInsets.symmetric(horizontal: 30.w, vertical: 6.h),
                    onTap: () {
                      if (onNavigate != null) {
                        onNavigate();
                        return;
                      }
                      Navigator.pop(context);

                      if (onConfirm != null) onConfirm();
                    },
                    title: dialogType == DialogType.confirmation
                        ? l10.confirm
                        : l10.proceed,
                  ).center(),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Helper Functions for Icons & Colors
IconData getIcon(DialogType type) {
  switch (type) {
    case DialogType.info:
      return Icons.info_outline;
    case DialogType.confirmation:
      return Icons.help_outline;
    case DialogType.error:
      return Icons.error_outline;
  }
}

Color getColor(DialogType type) {
  switch (type) {
    case DialogType.info:
      return Colors.blue;
    case DialogType.confirmation:
      return Colors.orange;
    case DialogType.error:
      return Colors.red;
  }
}
