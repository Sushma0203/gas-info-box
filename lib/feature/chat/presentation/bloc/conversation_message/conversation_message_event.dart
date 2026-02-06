// part of 'conversation_message_bloc.dart';

// abstract class ConversationMessageEvent extends Equatable {
//   const ConversationMessageEvent();

//   @override
//   List<Object> get props => [];
// }

// class FetchConversationMessage extends ConversationMessageEvent {
//   final String conversationId;
//   final bool isRefresh;
//   // final bool isChat;

//   FetchConversationMessage({
//     required this.conversationId,
//     this.isRefresh = true,
//     // this.isChat = false,
//   });
// }

// class AddMessageToListEvent extends ConversationMessageEvent {
//   final ConversationMessageModel conversationMessageModel;
//   final CreateConversationModel? createConversationModel;

//   AddMessageToListEvent({
//     required this.conversationMessageModel,
//     this.createConversationModel,
//   });
// }

// class AddSeenStatusEvent extends ConversationMessageEvent {
//   final ConversationMessageModel conversationMsgPusherModel;

//   AddSeenStatusEvent({required this.conversationMsgPusherModel});
// }

// class MessageFailedToSendEvent extends ConversationMessageEvent {
//   final ConversationMessageModel conversationMessageModel;

//   MessageFailedToSendEvent({
//     required this.conversationMessageModel,
//   });
// }

// class DeleteMessageEvent extends ConversationMessageEvent {
//   final MsgDeleteUnsendModel? deleteModel;
//   final ConversationMessageModel? conversationMessageModel;
//   DeleteMessageEvent({
//     this.deleteModel,
//     this.conversationMessageModel,
//   });
// }

// // ignore: must_be_immutable
// class EditMessageEvent extends ConversationMessageEvent {
//   ConversationMessageModel messageModel;

//   EditMessageEvent({
//     required this.messageModel,
//   });
// }

// // ignore: must_be_immutable
// class EditMessageEventLocal extends ConversationMessageEvent {
//   ConversationMessageModel? msgModel;
//   bool clearEditModel;

//   EditMessageEventLocal({
//     this.msgModel,
//     this.clearEditModel = false,
//   });
// }

// class DeleteMessageForMeEvent extends ConversationMessageEvent {
//   final MsgDeleteUnsendModel? deleteModel;
//   final ConversationMessageModel? conversationMessageModel;
//   DeleteMessageForMeEvent({
//     this.deleteModel,
//     this.conversationMessageModel,
//   });
// }
