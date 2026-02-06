import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/asset_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/authentication_required_widget.dart';
import 'package:gas_flutter/feature/auth/presentation/widget/login_required_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/card_container_widget.dart';
import 'package:gas_flutter/feature/home/presentation/widget/home_service_item_widget.dart';

class GunasoHomeWidget extends StatefulWidget {
  final HomeServiceItemDao dao;
  final VoidCallback onTap;
  const GunasoHomeWidget({super.key, required this.dao, required this.onTap});

  @override
  _GunasoHomeWidgetState createState() => _GunasoHomeWidgetState();
}

class _GunasoHomeWidgetState extends State<GunasoHomeWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CardContainerWidget(
      width: 0.29.sw,
      borderRadius: 25.r,
      child: LoginRequiredWidget(
        onTap: () {
          widget.onTap();
        },
        child: Column(
          children: [
            5.verticalSpace,
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _opacityAnimation.value,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: ImageRendererWidget(
                      fit: BoxFit.cover,
                      height: 50.h,
                      width: 50.w,
                      borderRadius: 100.r,
                      url: widget.dao.asset,
                    ),
                  ),
                );
              },
            ),
            10.verticalSpace,
            ValueListenableBuilder(
                valueListenable: _opacityAnimation,
                builder: (context, opacityAnimationValue, _) {
                  return AnimatedOpacity(
                    opacity: _opacityAnimation.value,
                    duration: const Duration(seconds: 1),
                    child: TextWidget(
                      widget.dao.title ?? '',
                      textType: TextTypeConstants.custom,
                      textOptions: TextOptions(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }),
            4.verticalSpace,
            TextWidget(
              widget.dao.description ?? '',
              textType: TextTypeConstants.custom,
              color: AppColors.greyColor,
              textAlign: TextAlign.center,
              textOptions: TextOptions(
                fontSize: 9.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
