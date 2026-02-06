import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/pusher_service/pusher_service.dart';
import 'package:gas_flutter/feature/chat/constants/chat_constants.dart';
import 'package:gas_flutter/feature/chat/group_chat/presentation/mixin/group_chat_mixin.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_search_list_item_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/slidable_delete_action_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/slidable_widget.dart';

class AbsChatConversationList extends StatefulWidget {
  const AbsChatConversationList({super.key});

  @override
  State<AbsChatConversationList> createState() =>
      AbsChatConversationListState();
}

class AbsChatConversationListState<T extends AbsChatConversationList>
    extends State<T> with GroupChatListMixin
// with GroupChatListMixin
{
  var _count = 0;
  var _tapPosition;

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    subscribeLogic(
      userId: getCurrentUserId ?? 0,
    );
  }

  //  subscribeLogic(
  //         userId: (conversationMembers?.userId ??
  //             conversationMembers?.user?.id ??
  //             -1));

  void subscribeLogic({required int userId}) async {
    await PusherService()
        .subscribeToConversationList(userId: (userId).toString());
  }

  Widget buildListWidget({
    EdgeInsets? padding,
    required BuildContext context,
    required List<ChatHomeConversationItemModel> allConversationList,
    required String navigateRoute,
    required Function(String conversationId) onDelete,
  }) {
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(
        height: 15.h,
      ),
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      itemCount: allConversationList.length,
      itemBuilder: (context, index) {
        Member? conversationMembers =
            allConversationList[index].members?.firstWhereOrNull(
                  (p0) => p0.userId != getCurrentUserId,
                );

        Member? otherMember =
            Member.fromJson(conversationMembers?.user?.toJson() ?? {});
        bool? hasSeenConversation =
            allConversationList[index].lastMessage?.readAt != null;
        int? lastMessageSenderId =
            allConversationList[index].lastMessage?.senderId;

        ChatHomeConversationItemModel getAllConversationModel =
            allConversationList[index];

        return CustomSlidableTile(
          key: UniqueKey(),
          onLongPress: () {
            _showMenu(
              ctx: context,
              delete: () {
                onDelete((allConversationList[index].id ?? '').toString());
              },
            );
          },
          onTapDown: _storePosition,
          onTap: () async {
            _onTap(
              model: allConversationList[index],
              currentUserRole:getCurrentUserRole(getAllConversationModel.id?.toString()),
              grpName: (allConversationList[index].isGroup == true)
                      ? (allConversationList[index].name ?? "")
                      : (otherMember.user?.fullnameNe ??
                          otherMember.user?.fullnameEn ??
                          otherMember.user?.name),
              isAllowedMsg: true,
              participantCount:
                  getAllConversationModel.members?.length.toString(),
              lastMessageSenderId: lastMessageSenderId,
              routeScreen: navigateRoute,
              hasSeenConversation: (hasSeenConversation) ? 1 : 0,
              member: otherMember,
              conversationId: (allConversationList[index].id ?? "").toString(),
              isGroupChat: false,
              grpImage: getAllConversationModel.image,
              canLeaveGrp: // getAllConversationModel.isLeavable ??
                  true,
            );
          },
          actionWidget: [
            SlidableDeleteActionWidget(
              onTap: () async {
                showCustomDialog(
                  dialogType: DialogType.confirmation,
                  context: context,
                  description:
                      'Are you sure you wan to delete this conversation?',
                );
              },
            )
          ],
          child: _chatHomeConversationItemWidget(
              getAllConversationModel: allConversationList[index],
              member: otherMember
              // member: model,
              ),
        );
      },
    );
  }

////// used in search member chat list

  Widget buildChatSearchListWidget({
    EdgeInsets? padding,
    required BuildContext context,
    required List<ChatHomeConversationItemModel> allConversationList,
    required String navigateRoute,
  }) {
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(
        width: 8.w,
      ),
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      itemCount: allConversationList.length,
      itemBuilder: (context, index) {
        return Builder(
          builder: (_) {
            // final String memberId = SecureStorageServices()
            //     .readEncryptedValue(key: AppConstants.memberId);

            final String? memberId = getString(key: ChatConstants.memberId);
            Member? otherMember = Member.fromJson(allConversationList[index]
                    .members
                    ?.firstWhere(
                      (element) => element.userId.toString() != memberId,
                    )
                    .user
                    ?.toJson() ??
                {});

            int? hasSeenConversation =
                (allConversationList[index].lastMessage?.readAt != null)
                    ? 1
                    : 0;
            int? lastMessageSenderId =
                allConversationList[index].lastMessage?.senderId;
            return ChatSearchListItem(
              onTap: () {
                _onTap(
                  model: allConversationList[index],
                  lastMessageSenderId: lastMessageSenderId,
                  routeScreen: navigateRoute,
                  hasSeenConversation: hasSeenConversation,
                  member: otherMember,
                  conversationId:
                      (allConversationList[index].id ?? "").toString(),
                );
              },
              memberModel: otherMember,
            );
          },
        );
      },
    );
  }

// to overlay delete option
  void _storePosition(TapDownDetails details) {
    _tapPosition = details.globalPosition;
  }

  void _showMenu({required BuildContext ctx, required VoidCallback delete}) {
    final RenderObject? overlay = Overlay.of(ctx).context.findRenderObject();
    showMenu(
      context: ctx,
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0.r)),
      items: <PopupMenuEntry<int>>[
        PopupMenuItem<int>(
          value: 0,
          onTap: delete,
          child: Text('Delete', style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
      position: RelativeRect.fromRect(_tapPosition & const Size(40, 40),
          Offset.zero & overlay!.semanticBounds.size),
    ).then<void>((int? delta) {
      if (delta == null) return;

      setState(() {
        _count = _count + delta;
      });
    });
  }

  void _onTap({
    Member? member,
    required int hasSeenConversation,
    required String routeScreen,
    required String conversationId,
    required ChatHomeConversationItemModel model,
    int? lastMessageSenderId,

    // grp chat
    String? currentUserRole,
    bool isGroupChat = false,
    String? grpName,
    String? grpImage,
    String? participantCount,
    bool canLeaveGrp = true,
    bool isAllowedMsg = true,

    // required int memberId,
  }) {
    Navigator.pushNamed(
      context,
      routeScreen,
      arguments: model,
    );
  }

  Widget _chatHomeConversationItemWidget({
    required ChatHomeConversationItemModel getAllConversationModel,
    Member? member,
  }) {
    Member? lastMessageSenderMember = getAllConversationModel.members
        ?.firstWhereOrNull(
            (p0) => p0.userId == getAllConversationModel.lastMessage?.senderId);
    return ChatHomeConversationItem(itemModel: getAllConversationModel);
  }
}
