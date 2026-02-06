// import 'package:dartz/dartz.dart';
// import 'package:equatable/equatable.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:gas_flutter/core/di/di_injectable.dart';
// import 'package:gas_flutter/feature/chat/data/repo/chat_repo.dart';
// import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart';
// import 'package:gas_flutter/feature/chat/presentation/bloc/conversation_message/conversation_message_state.dart';
// import 'package:network_service/network/failure_state.dart';

// part 'conversation_message_event.dart';

// class ConversationMessageBloc
//     extends Bloc<ConversationMessageEvent, ConversationMessageState> {
//   final ChatRepository _chatRepository = getIt<ChatRepository>();

//   ConversationMessageBloc() : super(ConversationMessageInitial()) {
//     on<FetchConversationMessage>(_fetchConversationMessage);
//     on<AddMessageToListEvent>(_addMessageToList);
//     on<DeleteMessageEvent>(_deleteMessage);
//     on<EditMessageEvent>(_editMessage);
//     on<EditMessageEventLocal>(_editMessageLocal);
//     on<AddSeenStatusEvent>(_changeSeenStatus);
//   }

//   void _fetchConversationMessage(FetchConversationMessage event,
//       Emitter<ConversationMessageState> emit) async {
//     int currentPage = event.isRefresh ? 1 : state.currentPage;
//     if (event.isRefresh) {
//       emit(
//         state.copyWith(
//           conversationList: [],
//           messageStatus: ConversationMessageStatus.loading,
//         ),
//       );
//     }

//     if (currentPage <= state.lastPage) {
//       Either<dynamic, FailureState> response =
//           await _chatRepository.getAllMessage(
//         conversationId: event.conversationId,
//         page: currentPage,
//       );
//       emit(
//         response.fold(
//           (l) {
//             try {
//               List<dynamic> responseData = l["data"];
//               List<ConversationMessageModel> f = [];
//               if (!event.isRefresh) {
//                 f.addAll(state.allConversationList);
//               }

//               if (responseData.isNotEmpty) {
//                 for (var element in responseData) {
//                   f.add(ConversationMessageModel.fromJson(element));
//                 }
//               }
//               return state.copyWith(
//                 currPage: l["meta"]["current_page"] + 1,
//                 lastPg: l["meta"]["last_page"],
//                 totalItem: l["meta"]["total"],
//                 conversationList: f,
//                 messageStatus: ConversationMessageStatus.success,
//               );
//             } catch (e) {
//               return state.copyWith(
//                 conversationList: [],
//                 failure: FailureState(
//                   message: "Parse Error",
//                 ),
//                 messageStatus: ConversationMessageStatus.failure,
//               );
//             }
//           },
//           (r) {
//             return state.copyWith(
//               failure: r,
//               conversationList: [],
//               messageStatus: ConversationMessageStatus.failure,
//             );
//           },
//         ),
//       );
//     }
//   }

//   void _addMessageToList(AddMessageToListEvent event,
//       Emitter<ConversationMessageState> emit) async {
//     List<ConversationMessageModel> addedMsg = [...state.allConversationList];
//     ConversationMessageModel newModel = event.conversationMessageModel;
//     if (event.createConversationModel?.image != null) {
//       newModel.localAttachments = [];
//       newModel.localAttachments!.add(event.createConversationModel!.image!);
//     } else if (event.createConversationModel?.file != null) {
//       newModel.file = event.createConversationModel?.file;
//     }
//     addedMsg.insertAll(0, [event.conversationMessageModel]);
//     emit(
//       state.copyWith(
//         conversationList: addedMsg,
//       ),
//     );
//     if (event.createConversationModel != null) {
//       final Either<dynamic, FailureState> response =
//           await _chatRepository.startConversation(
//         createConversationModel: event.createConversationModel!,
//       );
//       if (event.createConversationModel?.image != null) {
//         newModel.localAttachments = [];
//         newModel.localAttachments!.add(event.createConversationModel!.image!);
//       }
//       // addedMsg.insertAll(0, [event.conversationMessageModel]);

//       emit(
//         state.copyWith(
//           conversationList: addedMsg,
//         ),
//       );
//       emit(
//         response.fold((l) {
//           ConversationMessageModel messageModel = l;
//           addedMsg.removeAt(0);
//           addedMsg.insert(0, messageModel);
//           return state.copyWith(
//             conversationList: addedMsg,
//             messageStatus: ConversationMessageStatus.success,
//           );
//         }, (r) {
//           List<ConversationMessageModel> items = List.from([addedMsg]);
//           ConversationMessageModel conversationMessageModel =
//               event.conversationMessageModel;
//           items.insert(0, conversationMessageModel);
//           return state.copyWith(
//             conversationList: items,
//             messageStatus: ConversationMessageStatus.success,
//           );
//         }),
//       );
//     }
//   }

//   void _changeSeenStatus(AddSeenStatusEvent event, emit) async {
//     List<ConversationMessageModel> messageList = [...state.allConversationList];

//     messageList[0].id = event.conversationMsgPusherModel.id;

//     ConversationMessageModel? msgModel = messageList.firstWhereOrNull(
//         (element) => element.id == event.conversationMsgPusherModel.id);
//     if (msgModel != null) {
//       msgModel.status =
//           // event.conversationMsgPusherModel.status ?? ChatConstants.msgSeen;
//           ChatConstants.msgDelievered;
//     }
//     emit(
//       state.copyWith(
//         conversationList: messageList,
//         messageStatus: ConversationMessageStatus.success,
//       ),
//     );
//   }

//   void _editMessageLocal(EditMessageEventLocal event,
//       Emitter<ConversationMessageState> emit) async {
//     if (event.clearEditModel) {
//       emit(state.copyWith(editedMsgModel: ConversationMessageModel()));
//     }
//     emit(state.copyWith(editedMsgModel: event.msgModel));
//   }

//   void _editMessage(
//       EditMessageEvent event, Emitter<ConversationMessageState> emit) async {
//     List<ConversationMessageModel> allMessages = [...state.allConversationList];

//     int msgIndex = allMessages
//         .indexWhere((element) => element.id == event.messageModel.id);

//     allMessages.removeAt(msgIndex);
//     allMessages.insert(msgIndex, event.messageModel);

//     emit(
//       state.copyWith(conversationList: allMessages),
//     );

//     // final ConversationMessageModel editedMsgModel = ;
//   }

//   void _deleteMessage(
//       DeleteMessageEvent event, Emitter<ConversationMessageState> emit) async {
//     List<ConversationMessageModel> allMessages = [...state.allConversationList];
// // model from pusher response
//     if (event.conversationMessageModel != null) {
//       int deletedIndex = allMessages.indexWhere(
//         (element) => element.id == event.conversationMessageModel?.id,
//       );
//       ConversationMessageModel? newMessageModel =
//           event.conversationMessageModel;
//       allMessages.removeWhere(
//         (element) => element.id == newMessageModel!.id,
//       );
//       allMessages.insert(deletedIndex, newMessageModel!);
//       emit(
//         state.copyWith(conversationList: allMessages),
//       );
//     }

// // delete api request
//     if (event.deleteModel != null) {
//       final Either<dynamic, Failure> response =
//           await _chatRepository.deleteMsg(msgModel: event.deleteModel!);
//       emit(
//         response.fold(
//           (l) {
//             int deleteMsgIndex = allMessages.indexWhere(
//               (element) => element.id == event.deleteModel!.messageId,
//             );
//             var model = allMessages.firstWhere(
//               (element) => element.id == event.deleteModel!.messageId,
//             );
//             allMessages.removeAt(deleteMsgIndex);

//             if (event.deleteModel?.isDeleteForMyself ?? false) {
//               model.isUnSentForMe = true;
//             } else {
//               model.isUnsent = true;
//             }
//             allMessages.insert(deleteMsgIndex, model);
//             return state.copyWith(
//               conversationList: allMessages,
//               messageStatus: ConversationMessageStatus.success,
//             );
//           },
//           (r) {
//             return state.copyWith(
//               conversationList: allMessages,
//             );
//           },
//         ),
//       );
//     }
//   }
// }
