import 'package:flutter/material.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart' as picker;

class DatePickerUtils {
  static Future<DateTime?> showCustomDatePicker({
    required BuildContext context,
    DateTime? initialSelectedDate,
  }) async {
    return await showDatePicker(
      context: context,
      firstDate: DateTime(1990),
      initialDate: initialSelectedDate ?? DateTime.now(),
      lastDate: DateTime.now(),
      locale: Locale('En'),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor.lightModeColor,
              onPrimary: AppColors.whiteColor.lightModeColor,
              onSurface: Theme.of(context).primaryColor.withOpacity(0.8),
              shadow: Colors.transparent,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  static Future<picker.NepaliDateTime?> showNepaliDatePicker({
    required BuildContext context,
    picker.NepaliDateTime? initialDate,
  }) async {
    return await picker.showMaterialDatePicker(
      context: context,
      initialDate: initialDate ?? picker.NepaliDateTime.now(),
      firstDate: picker.NepaliDateTime(2000),
      lastDate: picker.NepaliDateTime(2090),
      initialDatePickerMode: DatePickerMode.day,
      builder: (context, child) {
        return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColors.primaryColor.lightModeColor,
                onPrimary: AppColors.whiteColor.lightModeColor,
                onSurface: Theme.of(context).primaryColor.withOpacity(0.8),
                shadow: Colors.transparent,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor:
                      Theme.of(context).primaryColor, // button text color
                ),
              ),
            ),
            child: child!);
      },
    );
  }
}
