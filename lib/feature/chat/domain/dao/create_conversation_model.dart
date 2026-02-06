import 'dart:io';

class CreateConversationModel {
  int? receiverId;
  String? message;
  String? type;
  File? image;
  File? file;
  File? audio;
  int? conversationMemberId;
  String? conversationId;

  CreateConversationModel({
    this.receiverId,
    this.audio,
    this.file,
    this.image,
    this.message,
    this.type,
    this.conversationMemberId,
    this.conversationId,
  });

  CreateConversationModel.fromJson(Map<String, dynamic> json,
      {bool isSendImages = false,
      bool isSendAudio = false,
      bool isSendFile = false}) {
    if (isSendImages) {
      image = json['image'];
      type = json['type'];
      file = json['file'];
    } else if (isSendAudio) {
      audio = json['audio'];
      type = json['type'];
    } else if (isSendFile) {
      file = json['file'];
      type = json['type'];
    } else {
      message = json['message'];
      type = json['type'];
    }
    receiverId = json['receiver_id'];
    conversationId = json['conversation_id'];
  }

  Map<String, dynamic> toJson(
      {bool isSendImages = false,
      bool isSendAudio = false,
      bool isFile = false}) {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (isSendImages) {
      data['image'] = this.image;
      data['type'] = 'image';
    } else if (isSendAudio) {
      data['audio'] = this.audio;
      data['type'] = 'audio';
    } else if (isFile) {
      data['file'] = this.file;
      data['type'] = 'file';
    } else {
      data['message'] = this.message;
      data['type'] = 'text';
    }
    if (receiverId != null) {
      data['receiver_id'] = this.receiverId;
    } else {
      data['conversation_id'] = this.conversationId;
    }

    return data;
  }
}
