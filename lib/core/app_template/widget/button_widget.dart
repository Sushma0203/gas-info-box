import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/svg_image_renderer_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/extension/widget_extension.dart';

class ButtonWidget extends StatefulWidget {
  final String title;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BorderRadius? borderRadius;
  final int debounceDuration;
  final double? height;
  final double? width;
  final EdgeInsets? padding;
  final bool isBorderButton;
  final double? fontSize;
  final double? assetSize;
  final ColorModel? fontColor;
  final ColorModel? borderColor;

  final ColorModel? bgColor;
  final String? asset;
  final AbsNormalStatus? absStatus;

  const ButtonWidget({
    super.key,
    required this.title,
    this.onTap,
    this.onLongPress,
    this.borderRadius,
    this.isBorderButton = false,
    this.asset,
    this.debounceDuration = 2,
    this.width,
    this.height,
    this.padding,
    this.fontSize,
    this.bgColor,
    this.assetSize,
    this.fontColor,
    this.absStatus,
    this.borderColor,
  });

  @override
  State<StatefulWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ButtonWidget>
    with TickerProviderStateMixin<ButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: UniqueKey(),
      borderRadius: widget.borderRadius,
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(seconds: 3),
        width: widget.width,
        height: widget.height,
        child: Container(
          margin: EdgeInsets.zero,
          decoration: BoxDecoration(
            color: getColorByTheme(
              context: context,
              colorClass: widget.isBorderButton
                  ? AppColors.whiteColor
                  : widget.bgColor ?? AppColors.primaryColor,
            ),
            borderRadius: BorderRadius.circular(
              20.r,
            ),
            border: Border.all(
                color: getColorByTheme(
              context: context,
              colorClass: widget.borderColor ?? AppColors.primaryColor,
            )),
          ),
          padding: widget.padding ??
              EdgeInsets.symmetric(
                vertical: 8.h,
                horizontal: 10.w,
              ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SvgImageRenderWidget(
                svgImagePath: widget.asset ?? '',
                height: widget.assetSize,
                svgColor: widget.bgColor,
              ).padRight(right: 6.w).visible(
                    widget.asset != null,
                  ),
              if (widget.absStatus == AbsNormalStatus.loading) ...{
                SizedBox(
                  height: 40.h,
                  width: 40.w,
                  child: CircularProgressIndicator(
                    backgroundColor: AppColors.whiteColor.lightModeColor,
                  ).center(),
                )
              } else ...{
                TextWidget(
                  widget.title,
                  textType: TextTypeConstants.custom,
                  color:
                      // widget.isBorderButton
                      //     ?
                      widget.fontColor ??
                          AppColors.whiteColor.copyWith(
                            lightModeColor: AppColors.whiteColor.lightModeColor,
                            darkModeColor: AppColors.whiteColor.darkModeColor,
                          ),
                  textOptions: TextOptions(
                    fontWeight: FontWeight.w500,
                    fontSize: widget.fontSize ?? 17.sp,
                  ),
                ).center(),
              }
            ],
          ),
        ),
      ),
    );
  }
}
