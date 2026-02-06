import 'package:dartz/dartz.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';
import 'package:gas_flutter/feature/chat/domain/dao/create_conversation_model.dart';
import 'package:gas_flutter/feature/chat/domain/dao/message_delete_unsend_model.dart';
import 'package:network_service/network/failure_state.dart';

abstract class ChatRepository {
  FutureDynamicFailure getAllConversation(
      {bool isFromRefresh = false, int page = 1});

  // FutureDynamicFailure getTotalConversations();

  FutureDynamicFailure getAllMessage(
      {required String conversationId, int page = 1});

  FutureDynamicFailure startConversation({required int receiverId});
  FutureDynamicFailure createConversation({required receiverId});

  FutureDynamicFailure readMessage({
    required String conversationId,
  });

  FutureDynamicFailure markAsSeen({
    required String conversationId,
  });

  FutureDynamicFailure searchMembers({
    String? searchData,
  });

  FutureDynamicFailure sendMessage({
    required String conversationId,
    required ConversationMessageModel messageModel,
  });

  // FutureDynamicFailure deleteMsg({
  //   required MsgDeleteUnsendModel msgModel,
  // });
  // FutureDynamicFailure deleteMsgForMyself({
  //   required MsgDeleteUnsendModel msgModel,
  // });

  // FutureDynamicFailure deleteConversation({
  //   required String conversationId,
  // });


}
