import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/feature/chat/domain/dao/member_model.dart';
import 'package:gas_flutter/feature/chat/presentation/bloc/get_all_conversation_bloc.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/chat_home_conversation_item_widget.dart';

mixin GroupChatListMixin {
  // List<ConversationMembers> get users =>
  //     locator<GroupChatBloc>().state.allConversationMembers.data ?? [];

  List<ChatHomeConversationItemModel> get members =>
      getIt<GetAllConversationBloc>().state.allConversationList;

  List<Member> getUsersByRole({
    required List<Member> allConversationMembers,
    String? role,
    List<String> rolesList = const [],
  }) {
    return allConversationMembers
        .where((user) => rolesList.isNotEmpty
            ? rolesList.contains(user.role)
            : user.role == role)
        .toList();
  }

  List<ChatMemberModel> getparticipantsMemberByRole({
    required String conversationId,
    List<String> roleList = const [],
    String? role,
  }) {
    List<Member> convoMembers = getUsersByRole(
      // TODO : check if this is correct
      allConversationMembers: [],
      rolesList: roleList,
      role: role,
    );
    return convoMembers
        .map((e) => ChatMemberModel.fromJson(e.user!.toJson()))
        .toList();
  }

  String? getCurrentUserRole(String? currentConversationId) {
    ChatHomeConversationItemModel? currentConvoMember =
        members.firstWhereOrNull((p0) =>
            p0.members?.firstOrNull?.conversationId.toString() ==
            currentConversationId.toString());
    Member? currentUser = currentConvoMember?.members?.firstWhereOrNull(
        (p0) => p0.userId?.toString() == getCurrentUserId.toString());

    return currentUser?.role;
  }

  Member? getLastMsgSenderMem(
      {required int lastMessageSenderId, required String conversationId}) {
    ChatHomeConversationItemModel? currentConvoMember =
        members.firstWhereOrNull((p0) =>
            p0.members?.firstOrNull?.conversationId.toString() ==
            conversationId);

    Member? lastMessageSenderMem = currentConvoMember?.members
        ?.firstWhereOrNull((p0) => p0.userId == lastMessageSenderId);

    return lastMessageSenderMem;
  }

  // for retrieviing a group of user photo for group image

  List<String> getConversationMembersPhotos({required List<Member>? members}) {
    return members?.map((e) => e.user?.imagePath ?? '').toList() ?? [];
  }
}
