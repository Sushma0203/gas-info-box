import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/asset_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/type_writer_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';

class AuthHeaderWidget extends StatefulWidget {
  final VoidCallback? onBackTapped;
  const AuthHeaderWidget({
    super.key,
    this.onBackTapped,
  });

  @override
  State<AuthHeaderWidget> createState() => _AuthHeaderWidgetState();
}

class _AuthHeaderWidgetState extends State<AuthHeaderWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _positionAnimation;
  @override
  void initState() {
    super.initState();
    // Animation Controller
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2000), // Smooth animation duration
    );

    // Tween Animation (starts from below and moves up)
    _positionAnimation = Tween<double>(begin: 90.h, end: 0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Start the animation when the widget is built
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.2.sh,
      width: double.infinity,
      color: getColorByTheme(
        context: context,
        colorClass: AppColors.primaryColor,
      ),
      child: Stack(
        children: [
          Stack(
            clipBehavior: Clip.antiAlias, // Allow overflow
            alignment: Alignment.bottomLeft,
            children: [
              Positioned(
                left: 0.3.sw,
                bottom: 20.h,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    0.2.sw.horizontalSpace,
                    TypeWriterWidget(
                      text: 'Welcome',
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    TypeWriterWidget(
                      text: 'To Gokarneshwor App',
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
              AnimatedBuilder(
                animation: _positionAnimation,
                builder: (context, child) {
                  return Positioned(
                    bottom: -_positionAnimation.value, // Moves up smoothly
                    left: 4.w,
                    child: AssetRendererWidget(
                      asset: AssetSource.nepaliPng,
                      height: 90.h,
                    ),
                  );
                },
              ),
            ],
          ),
          Positioned(
            top: 50,
            left: 10,
            child: Icon(
              Icons.arrow_back,
              color: getColorByTheme(
                context: context,
                colorClass: AppColors.whiteColor,
              ),
              size: 28.sp,
            ).onTap(
              widget.onBackTapped ??
                  () {
                    getIt<NavigationService>().pop();
                  },
            ),
          ),
        ],
      ),
    );
  }
}
