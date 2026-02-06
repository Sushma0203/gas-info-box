import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';

// ignore: must_be_immutable
class ChatSearchListItem extends StatelessWidget {
  final Member memberModel;
  VoidCallback? onTap;
  ChatSearchListItem({super.key, this.onTap, required this.memberModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: 100.w,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: AppColors.greyColor.lightModeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(
                    60,
                  )),
              padding: EdgeInsets.all(3.r),
              child: CircularCachedNetworkImage(
                imageUrl: memberModel.user?.imagePath ?? '',
                size: 60.r,
              ),
            ),
            10.verticalSpace,
            Text(
              // memberModel.nameNep?.split(' ').join('\n') ??
              // memberModel.nameEng?.split(' ').join('\n') ??
              // '',
              memberModel.user?.fullnameNe ??
                  memberModel.user?.fullnameEn ??
                  '',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontSize: 12.sp, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
