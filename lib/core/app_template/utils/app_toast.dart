import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';

void showErrorToast({
  required String message,
}) {
  showToast(
    message: message,
    type: ToastEnum.error,
  );
}

void showWarningToast({
  required String message,
}) {
  showToast(
    message: message,
    type: ToastEnum.warning,
  );
}

void showSuccessToast({
  required String message,
}) {
  showToast(
    message: message,
    type: ToastEnum.success,
  );
}

void showInfoToast({
  required String message,
}) {
  showToast(
    message: message,
    type: ToastEnum.info,
  );
}

void showToast({
  required String message,
  ToastEnum type = ToastEnum.info,
}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: getToastColor(type),
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

// Helper function to get color based on type
Color getToastColor(ToastEnum type) {
  switch (type) {
    case ToastEnum.error:
      return Colors.red;
    case ToastEnum.warning:
      return Colors.orange;
    case ToastEnum.success:
      return Colors.green;
    case ToastEnum.info:
      return AppColors.primaryColor.lightModeColor;
  }
}
