import 'package:flutter/material.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class LightDividerWidget extends StatelessWidget {
  const LightDividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: 3,
      color: getColorByTheme(
        context: context,
        colorClass: AppColors.lightGreyColor,
      ),
    );
  }
}
