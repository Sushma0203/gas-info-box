import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/font_style_extension.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';
import 'package:gas_flutter/feature/home/constants/home_screen_constant.dart';
import 'package:go_router/go_router.dart';

class BottomNavBarWidget extends StatelessWidget {
  final List<BottomNavigationBarItem> items;
  final BottomNavigationBarType type;
  final int currIndex;
  final Function()? onButtonNavPressed;

  const BottomNavBarWidget({
    super.key,
    required this.items,
    this.type = BottomNavigationBarType.fixed,
    required this.currIndex,
    this.onButtonNavPressed,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: AppColors.primaryColor.lightModeColor.withAlpha(160),
      type: BottomNavigationBarType.fixed,
      items: items,
      currentIndex: currIndex,
      selectedItemColor: Colors.white,
      unselectedItemColor: AppColors.whiteColor.lightModeColor.withAlpha(200),
      selectedIconTheme: IconThemeData(
        color: Colors.white,
        size: 28.sp, // Increase icon size if needed
      ),
      unselectedIconTheme: IconThemeData(
        size: 24,
      ),
      selectedLabelStyle:
          // TextStyle(
          //   color: Colors.white,
          //   fontFamily: context.getFontStyle(
          //     fontSize: !isEnglish ? 12.sp : 13.sp,
          //     fontWeight: FontWeight.w400,
          //     height: 1.8.h,
          // color: color ??
          //     ColorModel(
          //         lightModeColor: Color.fromARGB(255, 100, 100, 100),
          //         darkModeColor: Color(0xFF444444)),
          //   ),
          //   fontSize: 12.sp, // Increased font size
          //   fontWeight: FontWeight.bold,
          // ),
          context.getFontStyle(
        fontSize: 14.sp,
        color: AppColors.whiteColor,
        fontWeight: FontWeight.w400,
        height: 1.8.h,
        // color: color ??
        //     ColorModel(
        //         lightModeColor: Color.fromARGB(255, 100, 100, 100),
        //         darkModeColor: Color(0xFF444444)),
      ),
      unselectedLabelStyle:
          context.getFontStyle(fontSize: 12.sp, color: AppColors.blackColor
              // color: color ??
              //     ColorModel(
              //         lightModeColor: Color.fromARGB(255, 100, 100, 100),
              //         darkModeColor: Color(0xFF444444)),
              ),
      onTap: (int idx) {
        getIt<BottomNavCubit>().updateBottomNavBar(
          currentIndex: idx,
          activeSlug: HomeScreenConstant.getSlugByIndex(idx),
        );
        if (onButtonNavPressed != null) {
          onButtonNavPressed!();
        }
      },
    );
  }
}
