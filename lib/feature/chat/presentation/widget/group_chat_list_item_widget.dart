import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/cache_network_widget.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/feature/chat/group_chat/presentation/widget/group_chat_default_image.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/avatar_overshadow_widget.dart';

class GroupChatGroupListItem extends StatelessWidget {
  final VoidCallback onTap;
  final String? networkGrpPhoto;
  final String? grpName;
  final List<String>? userImageLIst;

  const GroupChatGroupListItem({
    super.key,
    required this.onTap,
    required this.networkGrpPhoto,
    required this.grpName,
    this.userImageLIst,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AvatarContainerOvershadowWidget(
            child: _buildAvatar(),
          ),
          Container(
            constraints: BoxConstraints(maxWidth: 60.w),
            child: TextWidget(
              grpName ?? '',
              textAlign: TextAlign.center,
              textType: TextTypeConstants.description,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return (networkGrpPhoto != null)
        ? NetworkImageCacheWidget(
            imageUrl: networkGrpPhoto ?? '',
            fit: BoxFit.cover,
            height: 60.h,
            width: 60.w,
          )
        : GroupChatDefaultImage(
            height: 60.h,
            width: 60.w,
            userPhotoList: userImageLIst ?? [],
          );
  }
}
