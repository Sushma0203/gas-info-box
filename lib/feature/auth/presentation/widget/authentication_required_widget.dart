import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/button_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/common/navigation_cubit.dart';

class AuthenticationRequiredWidget extends StatelessWidget {
  final Widget child;
  const AuthenticationRequiredWidget({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return !AppGlobalVarData.isAuthenticated
        ? Stack(
            children: [
              Center(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.lock_outline,
                        size: 60.sp,
                        color: getColorByTheme(
                          context: context,
                          colorClass: AppColors.primaryColor,
                        ),
                      ),
                      SizedBox(height: 16),
                      TextWidget(
                        "Login Required",
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(
                          fontSize: 26.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      8.verticalSpace,
                      TextWidget(
                        "You need to log in to access this feature. Please log in to continue.",
                        textAlign: TextAlign.center,
                        textType: TextTypeConstants.custom,
                        textOptions: TextOptions(
                          fontSize: 13.sp,
                        ),
                      ),
                      SizedBox(height: 20),
                      ButtonWidget(
                        width: 0.3.sw,
                        onTap: () {
                          getIt<BottomNavCubit>().reset();
                          getIt<NavigationService>().pushNamed(
                            RouteName.loginScreenRoute,
                          );
                        },
                        title: 'Login Now',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
        : child;
  }
}
