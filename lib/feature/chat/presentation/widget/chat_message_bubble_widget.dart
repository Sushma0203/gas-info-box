import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/extension/string_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';

class ChatMessageBubbleWidget extends StatelessWidget {
  const ChatMessageBubbleWidget({
    super.key,
    required this.messageModel,
    required this.showAvatar,
  });
  final ConversationMessageModel messageModel;
  final bool showAvatar;

  Sender? get senderMember {
    return messageModel.sender;
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: (messageModel.senderId != getCurrentUserId)
          ? Alignment.centerLeft
          : Alignment.centerRight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (messageModel.senderId != getCurrentUserId) ...[
            ChatSenderAvatarWidget(
              showAvatar: showAvatar,
              isMyMessage: messageModel.senderId == getCurrentUserId,
              image: senderMember?.photo ?? "",
              name: senderMember?.name ?? "",
            ),
            6.horizontalSpace,
          ],
          ConversationContainerWidget(
            messageModel: messageModel,
            isFromOther: (messageModel.senderId != getCurrentUserId),
          ),
          if ((messageModel.senderId == getCurrentUserId)) ...[
            6.horizontalSpace,
            ChatSenderAvatarWidget(
              showAvatar: showAvatar,
              isMyMessage: messageModel.senderId == getCurrentUserId,
              image: senderMember?.photo ?? "",
              name: senderMember?.name ?? "",
            )
          ],
        ],
      ),
    );
  }
}

class ChatSenderAvatarWidget extends StatelessWidget {
  const ChatSenderAvatarWidget({
    super.key,
    required this.name,
    required this.image,
    required this.isMyMessage,
    required this.showAvatar,
  });
  final String name;
  final String image;
  final bool isMyMessage;
  final bool showAvatar;

  @override
  Widget build(BuildContext context) {
    return showAvatar
        ? CircleAvatar(
            radius: 20.r,
            backgroundColor: isMyMessage
                ? getColorByTheme(
                    context: context, colorClass: AppColors.primaryColor)
                : Colors.black,
            child: image.isNotEmpty
                ? CachedNetworkImage(imageUrl: image)
                : TextWidget(
                    name.firstLetter(),
                    color: AppColors.whiteColor,
                  ),
          )
        : SizedBox(
            height: 35.h,
            width: 40.w,
          );
  }
}

class ConversationContainerWidget extends StatelessWidget {
  const ConversationContainerWidget(
      {super.key, required this.isFromOther, required this.messageModel});

  final bool isFromOther;
  final ConversationMessageModel messageModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 0.7.sw),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              bottomLeft: isFromOther ? Radius.zero : Radius.circular(8.r),
              bottomRight: !isFromOther ? Radius.zero : Radius.circular(8.r),
              topLeft: Radius.circular(8.r),
              topRight: Radius.circular(8.r)),
          color: isFromOther
              ? getColorByTheme(
                  context: context, colorClass: AppColors.secondaryColor)
              : Theme.of(context).primaryColor.withValues(alpha: 0.14)),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      child: Column(
        children: [
          if ((messageModel.filePath ?? "").isNotEmpty) ...[
            if ((messageModel.filePath ?? "").contains('http')) ...[
              Image.network(
                messageModel.filePath ?? "",
                height: 200.h,
                width: 150.w,
              ),
            ] else ...[
              Image.file(
                File(messageModel.filePath ?? ""),
                height: 200.h,
                width: 150.w,
              ),
            ],
            if ((messageModel.message ?? "").isNotEmpty) ...[
              5.verticalSpace,
            ]
          ],
          if ((messageModel.message ?? "").isNotEmpty) ...[
            TextWidget(messageModel.message ?? "")
          ]
        ],
      ),
    );
  }
}
