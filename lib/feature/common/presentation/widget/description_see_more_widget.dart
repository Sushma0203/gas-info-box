import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/localization/l10.dart';

class DescriptionSeeMoreWidget extends StatefulWidget {
  final String descrip;
  final int stringLength;

  const DescriptionSeeMoreWidget({
    required this.descrip,
    required this.stringLength,
    Key? key,
  }) : super(key: key);

  @override
  _DescriptionSeeMoreWidgetState createState() =>
      _DescriptionSeeMoreWidgetState();
}

class _DescriptionSeeMoreWidgetState extends State<DescriptionSeeMoreWidget> {
  final _isExpanded = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isExpanded,
      builder: (context, isExpanded, child) {
        return InkWell(
          onTap: () {
            _isExpanded.value = !_isExpanded.value;
          },
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                  color: getColorByTheme(
                    context: context,
                    colorClass: AppColors.blackColor,
                  ),
                  fontSize: 14.sp),
              children: [
                TextSpan(
                  style: TextStyle(letterSpacing: 0.2, height: 1.3),
                  text: isExpanded ||
                          widget.descrip.length <= widget.stringLength
                      ? widget.descrip
                      : '${widget.descrip.substring(0, widget.stringLength)}...',
                ),
                if (widget.descrip.length > widget.stringLength)
                  TextSpan(
                    text: isExpanded ? l10.see_less : " ${l10.see_more}",
                    style: TextStyle(
                        color: getColorByTheme(
                          context: context,
                          colorClass: AppColors.primaryColor,
                        ),
                        decoration: TextDecoration.underline),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        _isExpanded.value = !_isExpanded.value;
                      },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
