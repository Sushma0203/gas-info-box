import 'package:flutter/material.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

ThemeData get lightTheme => ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
    ).copyWith(
      scaffoldBackgroundColor: AppColors.backgroundColor.lightModeColor,
      primaryColor: AppColors.primaryColor.lightModeColor,
      brightness: Brightness.light,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: AppColors.primaryColor.lightModeColor,
          foregroundColor: AppColors.whiteColor.lightModeColor,
          extendedTextStyle: TextStyle(
            color: AppColors.whiteColor.lightModeColor,
          )),

      dividerColor:
          AppColors.primaryColor.lightModeColor.withValues(alpha: 0.2),
      // AppColors.borderColorLight,
      unselectedWidgetColor: AppColors.greyColor.lightModeColor,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundColor.lightModeColor,
        selectedItemColor: AppColors.greyShadeColor.lightModeColor,
        unselectedItemColor: AppColors.greyColor.lightModeColor,
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w400,
        ),
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          fillColor: AppColors.backgroundColor.lightModeColor,
          filled: true,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.backgroundColor.lightModeColor,
      ),
      colorScheme: ColorScheme(
        // status bar and app bar color
        surface: Colors.white,
        //app bar text color
        onSurface: Colors.black,
        //background surface color impact while scrolling
        surfaceTint: Colors.white,
        // impact for tab bar bottom
        surfaceContainerHighest: AppColors.primaryColor.lightModeColor,
        brightness: Brightness.light,
        error: Colors.red,
        onError: Colors.red,
        onPrimary: Colors.black,
        onSecondary: Colors.deepOrangeAccent,
        primary: Colors.black,
        secondary: Colors.deepOrangeAccent,
      ),
    );
