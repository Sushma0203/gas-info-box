import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/cutom_media/image_picker_services.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/permission_service/custom_permission_mx.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:hugeicons/hugeicons.dart';

class ChatInputWidget extends StatefulWidget {
  const ChatInputWidget({super.key, required this.chatModel});
  final ChatHomeConversationItemModel chatModel;
  @override
  State<ChatInputWidget> createState() => _ChatInputWidgetState();
}

class _ChatInputWidgetState extends State<ChatInputWidget>
    with CustomPermissionHandlerMx, ImagePickerServices {
  final TextEditingController ctrl = TextEditingController();

  ConversationMessageModel chatMsgModel = ConversationMessageModel(
    isLocalmsg: true,
    senderId: getCurrentUserId ?? -1,
  );

  _submit({required ConversationMessageModel model}) {
    getIt<GetAllConversationBloc>().add(
      SendMessageEvent(
        convoId: widget.chatModel.id ?? -1,
        messageModel: chatMsgModel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      child: Row(
        spacing: 8,
        children: [
          /// camera
          GestureDetector(
            onTap: () async {
              File? file = await handleOnTap(
                  context: context,
                  imageType: ImageType.camera,
                  isToCropImage: true,
                  isToCompressImage: false);
              if (file != null) {
                chatMsgModel.filePath = file.path;
              }
              if (chatMsgModel.filePath != null) {
                await _submit(model: chatMsgModel);
              }
            },
            child: HugeIcon(
              color: AppColors.primaryColor.lightModeColor,
              icon: HugeIcons.strokeRoundedCamera02,
              size: 30.h,
            ),
          ),
          2.horizontalSpace,
          GestureDetector(
            onTap: () async {
              File? file = await handleOnTap(
                  context: context,
                  imageType: ImageType.gallery,
                  isToCropImage: true,
                  isToCompressImage: false);
              if (file != null) {
                chatMsgModel.filePath = file.path;
              }
              if (chatMsgModel.filePath != null) {
                await _submit(model: chatMsgModel);
              }
            },
            child: HugeIcon(
              color: AppColors.primaryColor.lightModeColor,
              icon: CupertinoIcons.photo,
              size: 30.h,
            ),
          ),
          2.horizontalSpace,
          Expanded(
            child: TextField(
              controller: ctrl,
              minLines: 1,
              maxLines: 3,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    color: getColorByTheme(
                      context: context,
                      colorClass: AppColors.primaryColor,
                    ),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    color: getColorByTheme(
                      context: context,
                      colorClass: AppColors.primaryColor,
                    ),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: BorderSide(
                    color: getColorByTheme(
                      context: context,
                      colorClass: AppColors.primaryColor,
                    ),
                  ),
                ),
                hintText: 'Type your message...',
              ),
            ),
          ),
          5.horizontalSpace,
          InkWell(
              onTap: () {
                if (ctrl.text.trim().isNotEmpty) {
                  chatMsgModel.message = ctrl.text.trim();
                  _submit(model: chatMsgModel);
                  ctrl.clear();
                  FocusScope.of(context).unfocus();
                }
              },
              child: Icon(
                Icons.send,
                size: 30.h,
                color: AppColors.primaryColor.lightModeColor,
              )),
        ],
      ),
    );
  }
}
