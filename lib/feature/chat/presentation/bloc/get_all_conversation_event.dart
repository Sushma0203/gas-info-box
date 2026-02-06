import 'package:equatable/equatable.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';

abstract class GetAllConversationEvent extends Equatable {
  const GetAllConversationEvent();

  @override
  List<Object> get props => [];
}

class ChatSearchEvent extends GetAllConversationEvent {
  const ChatSearchEvent({this.searchData});
  final String? searchData;
}

class StartConversationEvent extends GetAllConversationEvent {
  const StartConversationEvent({required this.receiverId});
  final int receiverId;
}

class ResetStartConversationStatusEvent extends GetAllConversationEvent {}

class FetchGetAllConversationEvent extends GetAllConversationEvent {
  final bool isRefresh;
  const FetchGetAllConversationEvent({
    this.isRefresh = false,
  });
}

// class FetchTotalConversationEvent extends GetAllConversationEvent {
//   final bool isRefresh;

//   const FetchTotalConversationEvent({
//     this.isRefresh = false,
//   });
// }

class FetchMessageByIdEvent extends GetAllConversationEvent {
  final int convoId;
  final bool isToRefresh;

  const FetchMessageByIdEvent({
    required this.convoId,
    this.isToRefresh = false,
  });
}

class MarkAsSeenEvent extends GetAllConversationEvent {
  final int convoId;

  const MarkAsSeenEvent({
    required this.convoId,
  });
}

class SendMessageEvent extends GetAllConversationEvent {
  final int convoId;
  final ConversationMessageModel messageModel;
  const SendMessageEvent({
    required this.convoId,
    required this.messageModel,
  });
}

class UpdateMessageFromSocketEvent extends GetAllConversationEvent {
  final int convoId;
  final ConversationMessageModel messageModel;
  const UpdateMessageFromSocketEvent({
    required this.convoId,
    required this.messageModel,
  });
}

class UpdateMessageListFromSocketEvent extends GetAllConversationEvent {
  final List<ChatHomeConversationItemModel> msgList;
  const UpdateMessageListFromSocketEvent({
    required this.msgList,
  });
}

class AddConversationToListEvent extends GetAllConversationEvent {
  final ChatHomeConversationItemModel getAllConversationModel;

  const AddConversationToListEvent({required this.getAllConversationModel});
}

class DeleteConversation extends GetAllConversationEvent {
  final String conversationId;

  const DeleteConversation({required this.conversationId});
}

class ClearConversationState extends GetAllConversationEvent {
  const ClearConversationState();
}
