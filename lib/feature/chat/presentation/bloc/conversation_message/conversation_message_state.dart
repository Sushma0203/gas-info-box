// import 'package:cpn_uml/core/errors/failure.dart';
// import '../../model/conversation_message_model.dart';

// enum ConversationMessageStatus { initial, loading, success, failure }

// class ConversationMessageState {
//   ConversationMessageState({
//     this.allConversationList = const [],
//     this.conversationMessageStatus = ConversationMessageStatus.loading,
//     this.failure,
//     this.currentPage = 1,
//     this.editedMsgModel,
//     this.lastPage = 1,
//     this.totalItem = 0,
//   });

//   final List<ConversationMessageModel> allConversationList;
//   final ConversationMessageStatus conversationMessageStatus;
//   final Failure? failure;
//   ConversationMessageModel? editedMsgModel;
//   final int currentPage, lastPage, totalItem;

//   ConversationMessageState copyWith({
//     List<ConversationMessageModel>? conversationList,
//     ConversationMessageStatus? messageStatus,
//     ConversationMessageModel? editedMsgModel,
//     Failure? failure,
//     int? currPage,
//     int? lastPg,
//     int? totalItem,
//   }) {
//     return ConversationMessageState(
//       allConversationList: conversationList ?? this.allConversationList,
//       conversationMessageStatus:
//           messageStatus ?? this.conversationMessageStatus,
//       failure: failure ?? this.failure,
//       editedMsgModel: editedMsgModel ?? this.editedMsgModel,
//       currentPage: currPage ?? this.currentPage,
//       lastPage: lastPg ?? this.lastPage,
//       totalItem: totalItem ?? this.totalItem,
//     );
//   }
// }

// class ConversationMessageInitial extends ConversationMessageState {}
