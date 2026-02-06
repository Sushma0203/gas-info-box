import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class CustomCheckBox extends StatefulWidget {
  final double? height;
  final double? width;
  final Function(bool isCheck)? onChanged;
  final bool isCircle;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  const CustomCheckBox(
      {this.height,
      this.width,
      this.onChanged,
      this.isCircle = false,
      this.padding,
      this.borderColor,
      super.key});

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  final ValueNotifier<bool> _isChecked = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isChecked,
      builder: (context, isChecked, child) {
        return InkWell(
          onTap: () {
            _isChecked.value = !_isChecked.value;
            if (widget.onChanged != null) {
              widget.onChanged!(_isChecked.value);
            }
          },
          child: Padding(
            padding: widget.padding ??
                EdgeInsets.symmetric(vertical: 6.h, horizontal: 8.w),
            child: Container(
                height: widget.height ?? 23.h,
                width: widget.width ?? 25.w,
                decoration: BoxDecoration(
                    borderRadius: widget.isCircle
                        ? BorderRadius.circular(12.r)
                        : BorderRadius.circular(4.r),
                    border: Border.all(
                        color: widget.borderColor ??
                            AppColors.lightGreyColor.lightModeColor),
                    color: isChecked
                        ? AppColors.primaryColor.lightModeColor
                        : AppColors.whiteColor.lightModeColor),
                child: Center(
                  child: isChecked
                      ? Icon(
                          Icons.check,
                          color: AppColors.whiteColor.lightModeColor,
                          size: 18.sp,
                        )
                      : null,
                )),
          ),
        );
      },
    );
  }
}
