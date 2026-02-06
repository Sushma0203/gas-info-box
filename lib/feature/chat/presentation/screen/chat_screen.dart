import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/widget/pagination_ui/smart_listview_with_pagination.dart';
import 'package:gas_flutter/core/app_template/widget/text_widget.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/pusher_service/pusher_service.dart';
import 'package:gas_flutter/feature/chat/domain/dao/conversation_message_model.dart'
    hide Member;
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_event.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_state.dart';
import 'package:gas_flutter/feature/call/application/call_coordinator.dart';
import 'package:gas_flutter/feature/call/domain/entity/call_participant.dart';
import 'package:gas_flutter/feature/call/presentation/screen/calling_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_detail_end_drawer_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_input_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_message_bubble_widget.dart';
import 'package:gas_flutter/feature/common/presentation/widget/appbar_widget.dart';

class ChatMessageScreen extends StatefulWidget {
  const ChatMessageScreen({super.key, required this.chatModel});
  final ChatHomeConversationItemModel chatModel;

  @override
  State<ChatMessageScreen> createState() => _ChatMessageScreenState();
}

class _ChatMessageScreenState extends State<ChatMessageScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String conversationId = '';

  void subscribeAndListen({required String conversationId}) {
    // PusherService().subscribeToConversation(conversationId: conversationId);
  }

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
          statusBarColor: AppColors.primaryColor.lightModeColor),
    );
    super.initState();
    conversationId =
        (widget.chatModel.members?.firstOrNull?.conversationId ?? "-1")
            .toString();

    subscribeLogic(conversationId: int.tryParse(conversationId) ?? -1);

    callAPi();
  }

  void subscribeLogic({required int conversationId}) async {
    await PusherService()
        .subscribeToConversation(conversationId: (conversationId).toString());
  }

  @override
  void dispose() {
    // PusherService().unsubscribeConversation(conversationId: conversationId);
    super.dispose();
  }

  void callAPi({bool isToRefresh = true}) {
    getIt<GetAllConversationBloc>().add(FetchMessageByIdEvent(
        convoId: widget.chatModel.id ?? -1, isToRefresh: isToRefresh));
    subscribeAndListen(conversationId: conversationId);
  }

  String getChatName() {
    return widget.chatModel.name ??
        ((widget.chatModel.members?.firstWhereOrNull(
                    (ele) => (ele.userId ?? ele.user?.id) != getCurrentUserId))
                as Member?)
            ?.user
            ?.fullnameNe ??
        ((widget.chatModel.members?.firstWhereOrNull(
                    (ele) => (ele.userId ?? ele.user?.id) != getCurrentUserId))
                as Member?)
            ?.user
            ?.fullnameEn ??
        ((widget.chatModel.members?.firstWhereOrNull(
                    (ele) => (ele.userId ?? ele.user?.id) != getCurrentUserId))
                as Member?)
            ?.user
            ?.name ??
        "";
  }

  void _startOneToOneCall() {
    final participant = _resolvePeerParticipant();
    if (participant == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to start call for this thread.')),
      );
      return;
    }
    debugPrint('[Call] startOutgoingCall -> peerId=${participant.id}');
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CallingScreen(callee: participant),
      ),
    );
  }

  CallParticipant? _resolvePeerParticipant() {
    final members = widget.chatModel.members ?? [];
    final peer = members.firstWhereOrNull(
      (member) => (member.userId ?? member.user?.id) != getCurrentUserId,
    );
    debugPrint(
        '[Call] resolved member: userId=${peer?.userId}, profileId=${peer?.user?.id}');
    final peerId = peer?.userId ?? peer?.user?.id;
    if (peerId == null) {
      return null;
    }
    final peerName = peer?.user?.fullnameEn ??
        peer?.user?.fullnameNe ??
        peer?.user?.name ??
        widget.chatModel.name ??
        'User';
    final avatar = peer?.user?.imagePath ?? widget.chatModel.image;
    return CallParticipant(
      id: peerId.toString(),
      displayName: peerName,
      avatarUrl: avatar,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppbarWidget(
          title: (widget.chatModel.isGroup ?? false)
              ? widget.chatModel.name
              : getChatName(),
          action: [
            InkWell(onTap: _startOneToOneCall, child: Icon(Icons.call_rounded)),
            16.horizontalSpace,
            InkWell(
                onTap: () {
                  if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
                    _scaffoldKey.currentState?.closeEndDrawer();
                  } else {
                    _scaffoldKey.currentState?.openEndDrawer();
                  }
                },
                child: Icon(Icons.more_vert)),
            10.horizontalSpace
          ],
        ),
        body: Scaffold(
            key: _scaffoldKey,
            endDrawer: ChatDetailEndDrawerWidget(
              convId: widget.chatModel.id ?? -1,
              imageUrl: widget.chatModel.image ?? "",
              userName: widget.chatModel.name ?? "",
              isGroup: (widget.chatModel.isGroup ?? false),
            ),
            body: BlocSelector<GetAllConversationBloc, GetAllConversationState,
                AbsPaginationState<List<ConversationMessageModel>>>(
              selector: (state) {
                return state.converSationMap[widget.chatModel.id ?? -1] ??
                    initialPaginationState();
              },
              builder: (context, state) {
                return Column(
                  children: [
                    Expanded(
                      child: SmartListViewWithPagination(
                        showRefresh: false,
                        onRefresh: () {},
                        onLoading: () => callAPi(isToRefresh: false),
                        child: (state.data ?? []).isEmpty
                            ? Center(
                                child: TextWidget(
                                    'Start a conversation by sending the first message'))
                            : ListView.separated(
                                reverse: true,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 5.w, vertical: 10.h),
                                itemBuilder: (_, index) {
                                  final ConversationMessageModel message =
                                      state.data?[index] ??
                                          ConversationMessageModel();
                                  final ConversationMessageModel?
                                      previousMessage = (index > 0)
                                          ? (state.data ?? [])[index - 1]
                                          : null;

                                  final bool showAvatar =
                                      previousMessage == null ||
                                          previousMessage.senderId !=
                                              message.senderId;

                                  return ChatMessageBubbleWidget(
                                    showAvatar: showAvatar,
                                    messageModel: state.data![index],
                                  );
                                },
                                separatorBuilder: (_, __) => 10.verticalSpace,
                                itemCount: (state.data ?? []).length),
                      ),
                    ),
                    ChatInputWidget(
                      chatModel: widget.chatModel,
                    )
                  ],
                );
              },
            )),
      ),
    );
  }
}
