class MsgDeleteUnsendModel {
  int? conversationId;
  String? type;
  bool isDeleteForMyself;
  int? messageId;

  MsgDeleteUnsendModel(
      {this.conversationId,
      this.type,
      this.messageId,
      this.isDeleteForMyself = false});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['conversation_id'] = this.conversationId;
    data['message_id'] = this.messageId;
    data['type'] = this.type;

    return data;
  }
}
