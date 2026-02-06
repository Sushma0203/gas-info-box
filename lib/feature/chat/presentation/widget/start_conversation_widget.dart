import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';

class StartAConversationWidget extends StatelessWidget {
  const StartAConversationWidget({
    Key? key,
    this.height,
    this.isFullPage = true,
  }) : super(key: key);
  final double? height;
  final bool isFullPage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 1.sh,
      width: 1.sw,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (isFullPage) ...[
            Icon(
              Icons.message,
              size: 50.h,
              color: AppColors.greyColor.lightModeColor,
            ),
            SizedBox(height: 20.h),
          ],
          Text(
            "Start a New Conversation",
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          Text(
            "",
            // 'start a new conversation with your gurus',
            style: Theme.of(context)
                .textTheme
                .bodyLarge!
                .copyWith(fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
