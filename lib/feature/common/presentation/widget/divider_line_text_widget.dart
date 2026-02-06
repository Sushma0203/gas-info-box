import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gas_flutter/core/app_template/model/color_model.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class DividerLineTextWidget extends StatelessWidget {
  final String text;
  final ColorModel? color;
  const DividerLineTextWidget({super.key, required this.text, this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: getColorByTheme(
              context: context,
              colorClass: color ?? AppColors.lightGreyColor,
            ),
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: TextWidget(
            text,
            textType: TextTypeConstants.title,
            color: color,
          ),
        ),
        Expanded(
          child: Divider(
            color: getColorByTheme(
                context: context,
                colorClass: color ?? AppColors.lightGreyColor),
            thickness: 1,
          ),
        ),
      ],
    );
  }
}
