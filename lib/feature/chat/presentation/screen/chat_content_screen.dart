// import 'dart:convert';

// import 'package:dartz/dartz.dart' as z;
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gas_flutter/core/di/di_injectable.dart';
// import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
// import 'package:gas_flutter/feature/chat/data/repo/chat_repo.dart';
// import 'package:gas_flutter/feature/chat/domain/dao/create_conversation_model.dart';
// import 'package:gas_flutter/feature/chat/group_chat/presentation/mixin/group_chat_mixin.dart';
// import 'package:gas_flutter/feature/chat/presentation/bloc/conversation_message/conversation_message_bloc.dart';
// import 'package:network_service/network/failure_state.dart';

// import '../../../../core/constants/app_constants.dart';

// class ChatContentScreenModel {
//   final int receiverMemberId;
//   final int? lastMessageSenderId;
//   final String userName;
//   final String? image;
//   bool isFromNotification;
//   // final ConversationUserType conversationUserType;
//   final String? conversationId;
//   int hasSeenConversation;

//   // for groupchat

//   bool isGroupChat;
//   String? currentUserRole;
//   String? grpChatImage;
//   String? participantCount;
//   bool canLeaveGrp;
//   bool isAllowedToMsg;
//   ChatContentScreenModel({
//     required this.receiverMemberId,
//     required this.userName,
//     this.lastMessageSenderId,
//     this.isFromNotification = false,
//     this.image,
//     this.hasSeenConversation = -1,
//     required this.conversationId,

//     // group chat
//     this.isGroupChat = false,
//     this.currentUserRole,
//     this.grpChatImage,
//     this.participantCount,
//     this.canLeaveGrp = true,
//     this.isAllowedToMsg = true,

//     /// this is to display preview of content before asking question from content
//   });
// }

// class ChatContentScreen extends StatefulWidget {
//   static const String routeName = '/chat-content';

//   final ChatContentScreenModel? chatContentScreenModel;

//   const ChatContentScreen({super.key, this.chatContentScreenModel});

//   @override
//   State<ChatContentScreen> createState() => _ChatContentScreenState();
// }

// class _ChatContentScreenState extends State<ChatContentScreen>
//     with GroupChatListMixin {
//   //for sliding drawer to open
//   CreateConversationModel createConversationModel = CreateConversationModel();
//   String ownerMemberId = '1';
//   // getString().readEncryptedValue(key: AppConstants.memberId);

//   @override
//   void initState() {
// // for group chat conversation id required on sending messages

//     createConversationModel.conversationId =
//         widget.chatContentScreenModel?.conversationId ?? '-1';
//     // PusherServices.subscribeAndListen(
//     //   "private-chat-message.${widget.chatContentScreenModel?.conversationId}",
//     //   "App\\Events\\ChatEvent",
//     //   (data) {
//     //     if (data != null) {
//     //       var decodedData = json.decode(data.toString());
//     //       ConversationMessageModel model =
//     //           ConversationMessageModel.fromJson(decodedData['message']);

//     //       if (model.conversationMemberId.toString() != ownerMemberId) {
//     //         BlocProvider.of<ConversationMessageBloc>(context).add(
//     //           AddMessageToListEvent(
//     //             conversationMessageModel: model,
//     //           ),
//     //         );
//     //         _readMessage(widget.chatContentScreenModel!.conversationId!);
//     //       } else {
//     //         BlocProvider.of<ConversationMessageBloc>(context).add(
//     //           AddSeenStatusEvent(
//     //             conversationMsgPusherModel: model,
//     //           ),
//     //         );
//     //       }
//     //     }
//     //   },
//     // );
//     super.initState();
//     initialFunc();
//   }

//   initialFunc() {
//     if (widget.chatContentScreenModel!.isFromNotification) {
//       _readMessage(widget.chatContentScreenModel!.conversationId!);
//     }
//     if (widget.chatContentScreenModel?.conversationId != null) {
//       _fetchMessages(context, true);
//       if (widget.chatContentScreenModel?.hasSeenConversation != 1) {
//         if (widget.chatContentScreenModel?.lastMessageSenderId != null &&
//             widget.chatContentScreenModel?.lastMessageSenderId.toString() !=
//                 ownerMemberId) {
//           _readMessage(widget.chatContentScreenModel!.conversationId!);
//         }
//       }
//     }
//     // PusherServices.subscribeAndListen(
//     //     "private-chat-message-delete.${widget.chatContentScreenModel?.conversationId}",
//     //     "App\\Events\\DeleteMessageEvent", (data) {
//     //   if (data != null) {
//     //     var decodedData = json.decode(data.toString());
//     //     ConversationMessageModel model =
//     //         ConversationMessageModel.fromJson(decodedData['message']);
//     //     BlocProvider.of<ConversationMessageBloc>(context).add(
//     //       DeleteMessageEvent(
//     //         conversationMessageModel: model,
//     //       ),
//     //     );
//     //   }
//     // });
//   }

//   // to fetch all previous messages
//   void _fetchMessages(BuildContext context, [bool isRefresh = false]) {
//     BlocProvider.of<ConversationMessageBloc>(context)
//         .add(FetchConversationMessage(
//       conversationId: widget.chatContentScreenModel?.conversationId ?? "",
//       isRefresh: isRefresh,
//     ));
//   }

//   void _readMessage(String conversationId) async {
//     z.Either<dynamic, FailureState> response = await getIt<ChatRepository>().readMessage(conversationId: conversationId);
//     response.fold(
//       (l) => null,
//       (r) => null,
//     );
//   }

//   returnChatHome() {
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         return returnChatHome();
//       },
//       child: Scaffold(
//         resizeToAvoidBottomInset: true,
//         endDrawer: widget.chatContentScreenModel?.isGroupChat ?? false
//             ? GroupMembersListDrawer(
//                 grpName: widget.chatContentScreenModel?.userName ?? '',
//                 // removed for now as the state user role has not updated
//                 // currentUserRole:
//                 //     widget.chatContentScreenModel?.currentUserRole ?? '',
//                 grpImage: widget.chatContentScreenModel?.grpChatImage ?? '',
//                 conversationId:
//                     widget.chatContentScreenModel?.conversationId ?? '-1',
//                 canLeaveGrp: widget.chatContentScreenModel?.canLeaveGrp ?? true,
//               )
//             : null,
//         key: GroupChatConstants.groupChatMembersScaffoldKey,
//         appBar: CpnAppBar(
//           onTitleTapped: () {
//             GroupChatConstants.groupChatMembersScaffoldKey.currentState!
//                 .openEndDrawer();
//           },
//           centerTitle: !(widget.chatContentScreenModel?.isGroupChat ?? false),
//           elevation: 0.2,
//           title: widget.chatContentScreenModel?.userName ?? '',
//           subtitle: widget.chatContentScreenModel?.isGroupChat ?? false
//               ? ' ${widget.chatContentScreenModel?.participantCount} Participants'
//               : null,
//           subtitleStyle:
//               TextStyle(fontSize: 12.sp, color: AppColors.blackColor),
//           onNavigationBack: () {
//             returnChatHome();
//           },
//           actions: [
//             IconButton(
//               onPressed: () {
//                 GroupChatConstants.groupChatMembersScaffoldKey.currentState!
//                     .openEndDrawer();
//               },
//               icon: Icon(
//                 Icons.more_vert,
//                 color: AppColors.greyColor,
//               ),
//             )
//           ],
//         ),
//         body: GestureDetector(
//           child: SizedBox(
//             height: 1.sh,
//             width: 1.sw,
//             child: Column(
//               children: [
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 5.w)
//                         .copyWith(bottom: 10),
//                     child: ChatMessageViewWidget(
//                         isGrpChat:
//                             widget.chatContentScreenModel?.isGroupChat ?? false,
//                         senderUserName: widget.chatContentScreenModel?.userName,
//                         imageUrl: widget.chatContentScreenModel?.image ?? '',
//                         conversationId:
//                             widget.chatContentScreenModel?.conversationId ??
//                                 ""),
//                   ),
//                 ),
//                 Container(
//                   width: double.infinity,
//                   child: ChatInputWidget(
//                     isAllowedToMsg:
//                         widget.chatContentScreenModel?.currentUserRole ==
//                                 GroupChatConstants.admin
//                             ? true
//                             : (widget.chatContentScreenModel?.isAllowedToMsg ??
//                                 true),
//                     memberId:
//                         widget.chatContentScreenModel?.receiverMemberId ?? 0,
//                     createConversationModel: createConversationModel,
//                     isGroupChat:
//                         widget.chatContentScreenModel?.isGroupChat ?? false,
//                     callBack: (value) {
//                       createConversationModel = value;
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
