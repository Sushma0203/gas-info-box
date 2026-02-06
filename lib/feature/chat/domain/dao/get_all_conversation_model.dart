import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:gas_flutter/feature/chat/domain/dao/member_model.dart';

// ignore: must_be_immutable
// class GetAllConversationModel extends Equatable {
//   String? id;
//   String? uuid;
//   String? ownerType;
//   int? ownerId;
//   String? status;
//   int? isSeen;
//   String? lastMessage;
//   String? updatedAt;
//   int? lastMessageSenderId;
//   int? totalUnseenMessage;
//   String? createdAt;
//   dynamic deletedAt;

//   List<ConversationMembers>? conversationMembers;

//   int? unread;

//   // for group chat local values

//   bool? isGroupChat;

//   String? groupName;
//   String? groupImage;
//   bool? canLeave;

//   bool? allowedToMsg;

//   GetAllConversationModel({
//     this.id,
//     this.uuid,
//     this.status,
//     this.isSeen,
//     this.ownerId,
//     this.conversationMembers,
//     this.totalUnseenMessage,
//     this.lastMessage,
//     this.updatedAt,
//     this.createdAt,
//     this.lastMessageSenderId,
//     this.unread,
//     this.isGroupChat,
//     this.groupImage,
//     this.groupName,
//     this.canLeave,
//     this.allowedToMsg,
//   });

//   GetAllConversationModel.fromJson(Map<String, dynamic> json) {
//     try {
//       // for group chat
//       groupImage = json['image'];

//       id = json['id']?.toString();
//       uuid = json['uuid'] ?? json['conversation_id']?.toString();
//       status = json['status'];
//       ownerType = json['owner_type'];

//       ownerId = json['owner_id'];
//       isSeen = json['is_seen'] ? 1 : 0;
//       lastMessageSenderId = json['last_message_sender_id'];
//       totalUnseenMessage = json['total_unseen_messages'];
//       createdAt = json['created_at'];
//       updatedAt = json['updated_at'];
//       if (json['conversation_members'] != null) {
//         conversationMembers = <ConversationMembers>[];
//         json['conversation_members'].forEach((v) {
//           conversationMembers!.add(ConversationMembers.fromJson(v));
//         });
//       }
//       lastMessage = json['last_message'] == null
//           ? json['message'] == null
//               ? "New Message"
//               : json['message'].toString().trim()
//           : json['last_message'].toString().trim().isEmpty
//               ? "New Message"
//               : json['last_message'];

//       unread = json['unread'];
//       isGroupChat = json['is_group'] == 1;
//       groupName = json['name'];
//       canLeave = json['is_leavable'] != null ? json['is_leavable'] == 1 : true;
//       allowedToMsg = json['read_only'] != null ? json['read_only'] == 0 : true;
//     } catch (e) {
//       log("Error in GetAllConversationModel.fromJson: $e");
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['uuid'] = this.uuid;
//     data['status'] = this.status;
//     data['is_seen'] = this.isSeen;
//     data['created_at'] = this.createdAt;
//     data['updated_at'] = this.updatedAt;
//     data['last_message'] = this.lastMessage;
//     data['unread'] = this.unread;
//     return data;
//   }

//   @override
//   List<Object?> get props =>
//       [id, uuid, status, isSeen, lastMessage, createdAt, unread, updatedAt];
// }

// class ConversationMembers {
//   int? id;
//   String? uuid;
//   int? conversationId;
//   String? memberType;
//   int? memberId;
//   dynamic extras;
//   String? createdAt;
//   String? updatedAt;
//   dynamic deletedAt;
//   ChatMemberModel? member;
//   String? role;

//   ConversationMembers(
//       {this.id,
//       this.uuid,
//       this.conversationId,
//       this.memberType,
//       this.memberId,
//       this.extras,
//       this.createdAt,
//       this.updatedAt,
//       this.deletedAt,
//       this.role,
//       this.member});

//   ConversationMembers.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     uuid = json['uuid'];
//     conversationId = json['conversation_id'];
//     memberType = json['member_type'];
//     memberId = json['member_id'];
//     extras = json['extras'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     deletedAt = json['deleted_at'];
//     member = json['member'] != null
//         ? new ChatMemberModel.fromJson(json['member'])
//         : null;

//     role = json['role'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['uuid'] = this.uuid;
//     data['conversation_id'] = this.conversationId;
//     data['member_type'] = this.memberType;
//     data['member_id'] = this.memberId;
//     data['extras'] = this.extras;
//     data['created_at'] = this.createdAt;
//     data['updated_at'] = this.updatedAt;
//     data['deleted_at'] = this.deletedAt;

//     return data;
//   }
// }
