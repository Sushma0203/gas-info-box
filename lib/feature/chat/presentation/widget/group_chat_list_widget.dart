import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/chat/domain/dao/chat_content_model.dart';
import 'package:gas_flutter/feature/chat/group_chat/presentation/mixin/group_chat_mixin.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_state.dart';
import 'package:gas_flutter/feature/chat/presentation/screen/chat_landing_screen.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/group_chat_list_item_widget.dart';

class GroupChatGroupsListWidget extends StatelessWidget
    with GroupChatListMixin {
  const GroupChatGroupsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllConversationBloc, GetAllConversationState>(
      builder: (context, state) {
        final List<ChatHomeConversationItemModel> allConversation = state
            .allConversationList
            .where((element) => element.isGroup ?? false)
            .toList();
        allConversation.firstOrNull?.copyWith(

        );

        // final List<ChatHomeConversationItemModel> allConversation = [
        //   ChatHomeConversationItemModel(
        //     isGroup: true,
        //     id: 1,
        //     lastMessage: LastMessage(message: 'hi'),
        //     unreadCount: 1,
        //     members: [
        //       Member(
        //         user: User(
        //             id: 1,
        //             fullnameEn: 'Rafik',
        //             imagePath:
        //                 'https://blog.stocksnap.io/content/images/2022/02/smiling-woman_W6GFOSFAXA.jpg'),
        //       ),
        //       Member(
        //         user: User(
        //           id: 2,
        //           fullnameEn: 'Sujan',
        //           imagePath:
        //               'https://www.istockphoto.com/photo/the-beach-brings-me-happiness-gm954914984-260726500',
        //         ),
        //       ),
        //       Member(
        //         user: User(
        //             id: 3,
        //             fullnameEn: 'John',
        //             imagePath:
        //                 'https://media.istockphoto.com/id/1346125184/photo/group-of-successful-multiethnic-business-team.jpg?s=2048x2048&w=is&k=20&c=EA5GGz38Vh8XzvXI2rBswZqGG5yS0FdibX2soQDLP3Y='),
        //       ),
        //     ],
        //     participantCount: 3,
        //     grpName: 'Test Users Group',
        //     groupImage:
        //         'https://media.istockphoto.com/id/1346125184/photo/group-of-successful-multiethnic-business-team.jpg?s=2048x2048&w=is&k=20&c=EA5GGz38Vh8XzvXI2rBswZqGG5yS0FdibX2soQDLP3Y=',
        //   )
        // ];
        return BlocBuilder<GetAllConversationBloc, GetAllConversationState>(
          builder: (context, state) {
            if (state.getAllConversationStatus !=
                GetAllConversationStatus.success) {
              return BuildListViewCardShimmer();
            } else {
              return ListView.separated(
                padding: EdgeInsets.zero,
                separatorBuilder: (context, index) => 10.horizontalSpace,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: allConversation.length,
                itemBuilder: (context, index) {
                  ChatHomeConversationItemModel model = allConversation[index];
                  return GroupChatGroupListItem(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        RouteName.chatMessageScreen,
                        arguments: ChatHomeConversationItemModel(
                          id: model.id,
                          isGroup: model.isGroup,
                          participantCount: model.participantCount,
                          name: model.name,
                          networkGrpPhoto: model.networkGrpPhoto,
                          groupImage: model.groupImage,
                          lastMessageSenderId: model.lastMessageSenderId,
                        ),
                        // ChatContentScreenModel(
                        //   participantCount:
                        //       model.conversationMembers?.length.toString(),
                        //   conversationId: model.id,
                        //   lastMessageSenderId: model.lastMessageSenderId,
                        //   receiverMemberId: 0,
                        //   image: model.groupImage ?? '',
                        //   currentUserRole: getCurrentUserRole(model.id),
                        //   hasSeenConversation: model.isSeen ?? -1,
                        //   isGroupChat: model.isGroupChat ?? false,
                        //   grpChatImage: model.groupImage,
                        //   canLeaveGrp: model.canLeave ?? true,
                        //   userName: model.groupName ?? '',
                        //   isAllowedToMsg: model.allowedToMsg ?? true,
                        // ),
                      );
                    },
                    grpName: model.name,
                    networkGrpPhoto: model.networkGrpPhoto,
                    userImageLIst: getConversationMembersPhotos(
                      members: model.members,
                    ),
                  );
                },
              );
            }
          },
        );
      },
    );
  }
}
