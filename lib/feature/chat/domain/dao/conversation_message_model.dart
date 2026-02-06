// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:equatable/equatable.dart';

// class ConversationMessageModel {
//   int? id;
//   String? image;
//   String? uuid;
//   String? status;
//   String? ownerType;
//   int? ownerId;
//   bool? isSeen;
//   int? lastMessageSenderId;
//   int? totalUnseenMessages;
//   String? createdAt;
//   String? updatedAt;
//   List<ConversationMember>? conversationMembers;
//   String? lastMessage;
//   String? message;
//   int? unread;
//   bool? isGroup;
//   String? name;
//   bool? isLeavable;
//   bool? readOnly;
//   List<Message>? messages;
//   File? imageFile;

//   /// to revome localmsg once socket listens
//   bool? isLocalmsg;

//   ConversationMessageModel({
//     this.id,
//     this.image,
//     this.uuid,
//     this.status,
//     this.ownerType,
//     this.ownerId,
//     this.isSeen,
//     this.lastMessageSenderId,
//     this.totalUnseenMessages,
//     this.createdAt,
//     this.updatedAt,
//     this.conversationMembers,
//     this.lastMessage,
//     this.message,
//     this.unread,
//     this.isGroup,
//     this.name,
//     this.isLeavable,
//     this.readOnly,
//     this.messages,
//     this.isLocalmsg,
//     this.imageFile,
//   });

//   factory ConversationMessageModel.fromJson(Map<String, dynamic> json) {
//     return ConversationMessageModel(
//       id: json['id'],
//       image: json['image'],
//       uuid: json['uuid'],
//       status: json['status'],
//       ownerType: json['owner_type'],
//       ownerId: json['owner_id'] ?? json['sender_id'],
//       isSeen: json['is_seen'],
//       lastMessageSenderId: json['last_message_sender_id'] ?? json['sender_id'],
//       totalUnseenMessages: json['total_unseen_messages'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//       conversationMembers: json['conversation_members'] != null
//           ? (json['conversation_members'] as List)
//               .map((e) => ConversationMember.fromJson(e))
//               .toList()
//           : [],
//       lastMessage: json['last_message'],
//       message: json['message'],
//       unread: json['unread'],
//       isGroup: json['is_group'],
//       name: json['name'],
//       isLeavable: json['is_leavable'],
//       readOnly: json['read_only'],
//       imageFile: json['attachment'],
//       messages: json['messages'] != null
//           ? (json['messages'] as List).map((e) => Message.fromJson(e)).toList()
//           : [],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'image': image,
//       'uuid': uuid,
//       'status': status,
//       'owner_type': ownerType,
//       'owner_id': ownerId,
//       'is_seen': isSeen,
//       'last_message_sender_id': lastMessageSenderId,
//       'total_unseen_messages': totalUnseenMessages,
//       'created_at': createdAt,
//       'updated_at': updatedAt,
//       'conversation_members':
//           conversationMembers?.map((e) => e.toJson()).toList(),
//       'last_message': lastMessage,
//       'message': message,
//       'unread': unread,
//       'sender_id': ownerId,
//       'is_group': isGroup,
//       'name': name,
//       'is_leavable': isLeavable,
//       'read_only': readOnly,
//       'messages': messages?.map((e) => e.toJson()).toList(),
//       'imageFile': imageFile,
//     };
//   }
// }

// class ConversationMember {
//   int? id;
//   String? uuid;
//   int? conversationId;
//   String? memberType;
//   int? memberId;
//   Map<String, dynamic>? extras;
//   String? role;
//   Member? member;

//   ConversationMember({
//     this.id,
//     this.uuid,
//     this.conversationId,
//     this.memberType,
//     this.memberId,
//     this.extras,
//     this.role,
//     this.member,
//   });

//   factory ConversationMember.fromJson(Map<String, dynamic> json) {
//     return ConversationMember(
//       id: json['id'],
//       uuid: json['uuid'],
//       conversationId: json['conversation_id'],
//       memberType: json['member_type'],
//       memberId: json['member_id'],
//       extras: json['extras'] ?? {},
//       role: json['role'],
//       member: Member.fromJson(json['member']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'uuid': uuid,
//       'conversation_id': conversationId,
//       'member_type': memberType,
//       'member_id': memberId,
//       'extras': extras,
//       'role': role,
//       'member': member?.toJson(),
//     };
//   }
// }

// class Member {
//   int? id;
//   String? nameEng;
//   String? nameNep;
//   String? photo;

//   Member({
//     this.id,
//     this.nameEng,
//     this.nameNep,
//     this.photo,
//   });

//   factory Member.fromJson(Map<String, dynamic> json) {
//     return Member(
//       id: json['id'],
//       nameEng: json['name_eng'],
//       nameNep: json['name_nep'],
//       photo: json['photo'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name_eng': nameEng,
//       'name_nep': nameNep,
//       'photo': photo,
//     };
//   }
// }

// class Message {
//   int? id;
//   int? conversationId;
//   int? conversationMemberId;
//   String? type;
//   String? message;
//   String? sendAt;
//   String? readAt;
//   String? status;
//   bool? unsent;

//   Message({
//     this.id,
//     this.conversationId,
//     this.conversationMemberId,
//     this.type,
//     this.message,
//     this.sendAt,
//     this.readAt,
//     this.status,
//     this.unsent,
//   });

//   factory Message.fromJson(Map<String, dynamic> json) {
//     return Message(
//       id: json['id'],
//       conversationId: json['conversation_id'],
//       conversationMemberId: json['conversation_member_id'],
//       type: json['type'],
//       message: json['message'],
//       sendAt: json['send_at'],
//       readAt: json['read_at'],
//       status: json['status'],
//       unsent: json['unsent'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'conversation_id': conversationId,
//       'conversation_member_id': conversationMemberId,
//       'type': type,
//       'message': message,
//       'send_at': sendAt,
//       'read_at': readAt,
//       'status': status,
//       'unsent': unsent,
//     };
//   }
// }

class ConversationMessageModel extends Equatable {
  int? id;
  int? conversationId;
  int? conversationMemberId;
  int? senderId;
  String? type;
  String? message;
  String? filePath;
  String? sendAt;
  String? readAt;
  String? status;
  bool? unsent;
  String? createdAt;
  String? updatedAt;
  Sender? sender;
  //   /// to revome localmsg once socket listens
  bool? isLocalmsg;
  String? localUuid;

  ConversationMessageModel({
    this.id,
    this.conversationId,
    this.conversationMemberId,
    this.senderId,
    this.type,
    this.message,
    this.filePath,
    this.sendAt,
    this.readAt,
    this.status,
    this.unsent,
    this.createdAt,
    this.updatedAt,
    this.sender,
    this.isLocalmsg,
    this.localUuid,
  });

  ConversationMessageModel.fromJson(Map<String, dynamic> json) {
    isLocalmsg = json['isLocalmsg'];
    id = json['id'];
    conversationId = int.tryParse(json['conversation_id'].toString());
    conversationMemberId = json['conversation_member_id'];
    senderId = json['sender_id'];
    type = json['type'];
    message = json['message'];
    filePath = json['file_path'];
    sendAt = json['send_at'];
    readAt = json['read_at'];
    status = json['status'];
    unsent = json['unsent'];
    localUuid = null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['conversation_id'] = conversationId;
    data['conversation_member_id'] = conversationMemberId;
    data['sender_id'] = senderId;
    data['type'] = type;
    data['message'] = message;
    data['file_path'] = filePath;
    data['send_at'] = sendAt;
    data['read_at'] = readAt;
    data['status'] = status;
    data['unsent'] = unsent;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (sender != null) {
      data['sender'] = sender!.toJson();
    }
    return data;
  }

  ConversationMessageModel copyWith({
    int? id,
    int? conversationId,
    int? conversationMemberId,
    int? senderId,
    String? type,
    String? message,
    String? filePath,
    String? sendAt,
    String? readAt,
    String? status,
    bool? unsent,
    String? createdAt,
    String? updatedAt,
    Sender? sender,
    bool? isLocalmsg,
    String? localUuid,
  }) {
    return ConversationMessageModel(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      conversationMemberId: conversationMemberId ?? this.conversationMemberId,
      senderId: senderId ?? this.senderId,
      type: type ?? this.type,
      message: message ?? this.message,
      filePath: filePath ?? this.filePath,
      sendAt: sendAt ?? this.sendAt,
      readAt: readAt ?? this.readAt,
      status: status ?? this.status,
      unsent: unsent ?? this.unsent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      sender: sender ?? this.sender,
      isLocalmsg: isLocalmsg ?? this.isLocalmsg,
      localUuid: localUuid ?? this.localUuid,
    );
  }

  @override
  List<Object?> get props => [
        id,
        conversationId,
        conversationMemberId,
        senderId,
        type,
        message,
        filePath,
        sendAt,
        readAt,
        status,
        unsent,
        createdAt,
        updatedAt,
        sender,
        isLocalmsg,
        localUuid,
      ];
}

class Sender {
  int? id;
  String? name;
  String? photo;

  Sender({this.id, this.name, this.photo});

  Sender.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['photo'] = photo;
    return data;
  }
}
