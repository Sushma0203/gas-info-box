class ChatContentScreenModel {
  final int receiverMemberId;
  final int? lastMessageSenderId;
  final String userName;
  final String? image;
  bool isFromNotification;
  // final ConversationUserType conversationUserType;
  final String? conversationId;
  int hasSeenConversation;

  // for groupchat

  bool isGroupChat;
  String? currentUserRole;
  String? grpChatImage;
  String? participantCount;
  bool canLeaveGrp;
  bool isAllowedToMsg;
  ChatContentScreenModel({
    required this.receiverMemberId,
    required this.userName,
    this.lastMessageSenderId,
    this.isFromNotification = false,
    this.image,
    this.hasSeenConversation = -1,
    required this.conversationId,

    // group chat
    this.isGroupChat = false,
    this.currentUserRole,
    this.grpChatImage,
    this.participantCount,
    this.canLeaveGrp = true,
    this.isAllowedToMsg = true,

    /// this is to display preview of content before asking question from content
  });
}
