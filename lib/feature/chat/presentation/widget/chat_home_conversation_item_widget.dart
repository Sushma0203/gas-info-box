import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gas_flutter/core/constants/app_colors.dart';
import 'package:gas_flutter/core/constants/asset_source.dart';
import 'package:gas_flutter/core/extension/list_extension.dart';
import 'package:gas_flutter/core/global_data/global_var_data.dart';
import 'package:gas_flutter/core/utils/datetime_utils.dart';
import 'package:gas_flutter/feature/chat/presentation/widget/avatar_overshadow_widget.dart';

class ChatHomeConversationItemModel {
  int? id;
  String? uuid;
  String? name;
  String? image;
  String? status;
  bool? isGroup;
  String? createdAt;
  String? updatedAt;
  int? createdBy;
  List<Member>? members;
  LastMessage? lastMessage;
  int? unreadCount;

  // group chat values
  int? participantCount;
  String? groupImage;
  String? grpName;
  int? lastMessageSenderId;
  String? networkGrpPhoto;
  ChatHomeConversationItemModel({
    this.id,
    this.uuid,
    this.name,
    this.image,
    this.status,
    this.isGroup,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.members,
    this.participantCount,
    this.lastMessage,
    this.unreadCount,
    this.networkGrpPhoto,
    this.groupImage,
    this.grpName,
    this.lastMessageSenderId,
  });

  factory ChatHomeConversationItemModel.fromJson(Map<String, dynamic> json) {
    return ChatHomeConversationItemModel(
      id: json['id'],
      unreadCount: json['unread_count'],
      uuid: json['uuid'],
      name: json['name'],
      image: json['image'],
      status: json['status'],
      isGroup: json['is_group'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      createdBy: json['created_by'],
      members: json['members'] != null
          ? (json['members'] as List<dynamic>?)
              ?.map((e) => Member.fromJson(e))
              .toList()
          : [],
      lastMessage: json['last_message'] != null
          ? LastMessage.fromJson(json['last_message'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'name': name,
      'unread_count': unreadCount,
      'image': image,
      'status': status,
      'is_group': isGroup,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'created_by': createdBy,
      'members': members?.map((e) => e.toJson()).toList(),
      'last_message': lastMessage?.toJson(),
    };
  }

  ChatHomeConversationItemModel copyWith({
    int? id,
    String? uuid,
    String? name,
    String? image,
    String? status,
    bool? isGroup,
    String? createdAt,
    String? updatedAt,
    int? createdBy,
    List<Member>? members,
    LastMessage? lastMessage,
    int? unreadCount,

    // group chat values
    int? participantCount,
    String? groupImage,
    String? grpName,
    String? networkGrpPhoto,
    int? lastMessageSenderId,
  }) {
    return ChatHomeConversationItemModel(
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      id: id ?? this.id,
      image: image ?? this.image,
      isGroup: isGroup ?? this.isGroup,
      lastMessage: lastMessage ?? this.lastMessage,
      members: members ?? this.members,
      name: name ?? this.name,
      status: status ?? this.status,
      unreadCount: unreadCount ?? this.unreadCount,
      updatedAt: updatedAt ?? this.updatedAt,
      uuid: uuid ?? this.uuid,
      participantCount: participantCount ?? this.participantCount,
      groupImage: groupImage ?? this.groupImage,
      grpName: grpName ?? this.grpName,
      networkGrpPhoto: networkGrpPhoto ?? this.networkGrpPhoto,
      lastMessageSenderId: lastMessageSenderId ?? this.lastMessageSenderId,
    );
  }
}

class Member {
  int? id;
  int? conversationId;
  int? userId;
  String? role;
  String? createdAt;
  String? updatedAt;
  User? user;

  Member({
    this.id,
    this.conversationId,
    this.userId,
    this.role,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['id'],
      conversationId: json['conversation_id'],
      userId: json['user_id'],
      role: json['role'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'user_id': userId,
      'role': role,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'user': user?.toJson(),
    };
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  int? palikaId;
  String? wardNo;
  int? branchId;
  int? employeeId;
  int? representativeId;
  bool? isBranchUser;
  bool? isWardUser;
  String? mobileNo;
  String? userType;
  int? genderId;
  String? address;
  String? imagePath;
  String? fullnameEn;
  String? fullnameNe;
  bool? status;
  int? userInfoId;
  bool? isGunasoAdministrator;
  bool? isGunasoAdmin;
  bool? isGunasoOperator;
  String? otp;
  String? otpCreatedOn;
  int? otpCount;
  String? deletedAt;
  bool? isPalikaUser;
  bool? isChatOperator;
  dynamic kycUpdate;
  int? palikaMapId;
  int? applicantId;

  User({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.palikaId,
    this.wardNo,
    this.branchId,
    this.employeeId,
    this.representativeId,
    this.isBranchUser,
    this.isWardUser,
    this.mobileNo,
    this.userType,
    this.genderId,
    this.address,
    this.imagePath,
    this.fullnameEn,
    this.fullnameNe,
    this.status,
    this.userInfoId,
    this.isGunasoAdministrator,
    this.isGunasoAdmin,
    this.isGunasoOperator,
    this.otp,
    this.otpCreatedOn,
    this.otpCount,
    this.deletedAt,
    this.isPalikaUser,
    this.isChatOperator,
    this.kycUpdate,
    this.palikaMapId,
    this.applicantId,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      palikaId: json['palika_id'],
      wardNo: json['ward_no'],
      branchId: json['branch_id'],
      employeeId: json['employee_id'],
      representativeId: json['representative_id'],
      isBranchUser: json['is_branch_user'],
      isWardUser: json['is_ward_user'],
      mobileNo: json['mobile_no'],
      userType: json['user_type'],
      genderId: json['gender_id'],
      address: json['address'],
      imagePath: json['image_path'],
      fullnameEn: json['fullname_en'],
      fullnameNe: json['fullname_ne'],
      status: json['status'],
      userInfoId: json['user_info_id'],
      isGunasoAdministrator: json['is_gunaso_administrator'],
      isGunasoAdmin: json['is_gunaso_admin'],
      isGunasoOperator: json['is_gunaso_operator'],
      otp: json['otp'],
      otpCreatedOn: json['otp_created_on'],
      otpCount: json['otp_count'],
      deletedAt: json['deleted_at'],
      isPalikaUser: json['is_palika_user'],
      isChatOperator: json['is_chat_operator'],
      kycUpdate: json['kyc_update'],
      palikaMapId: json['palika_map_id'],
      applicantId: json['applicant_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'email_verified_at': emailVerifiedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'palika_id': palikaId,
      'ward_no': wardNo,
      'branch_id': branchId,
      'employee_id': employeeId,
      'representative_id': representativeId,
      'is_branch_user': isBranchUser,
      'is_ward_user': isWardUser,
      'mobile_no': mobileNo,
      'user_type': userType,
      'gender_id': genderId,
      'address': address,
      'image_path': imagePath,
      'fullname_en': fullnameEn,
      'fullname_ne': fullnameNe,
      'status': status,
      'user_info_id': userInfoId,
      'is_gunaso_administrator': isGunasoAdministrator,
      'is_gunaso_admin': isGunasoAdmin,
      'is_gunaso_operator': isGunasoOperator,
      'otp': otp,
      'otp_created_on': otpCreatedOn,
      'otp_count': otpCount,
      'deleted_at': deletedAt,
      'is_palika_user': isPalikaUser,
      'is_chat_operator': isChatOperator,
      'kyc_update': kycUpdate,
      'palika_map_id': palikaMapId,
      'applicant_id': applicantId,
    };
  }
}

class LastMessage {
  int? id;
  int? conversationId;
  int? conversationMemberId;
  String? type;
  String? message;
  String? sendAt;
  String? readAt;
  String? status;
  bool? unsent;
  String? createdAt;
  String? updatedAt;
  int? senderId;
  String? filePath;
  dynamic sender;
  User? user;

  LastMessage({
    this.id,
    this.conversationId,
    this.conversationMemberId,
    this.type,
    this.message,
    this.sendAt,
    this.readAt,
    this.status,
    this.unsent,
    this.createdAt,
    this.updatedAt,
    this.senderId,
    this.filePath,
    this.sender,
    this.user,
  });

  factory LastMessage.fromJson(Map<String, dynamic> json) {
    return LastMessage(
      id: json['id'],
      conversationId: json['conversation_id'],
      conversationMemberId: json['conversation_member_id'],
      type: json['type'],
      message: json['message'],
      sendAt: json['send_at'],
      readAt: json['read_at'],
      status: json['status'],
      unsent: json['unsent'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      senderId: json['sender_id'],
      filePath: json['file_path'],
      sender: json['sender'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'conversation_member_id': conversationMemberId,
      'type': type,
      'message': message,
      'send_at': sendAt,
      'read_at': readAt,
      'status': status,
      'unsent': unsent,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'sender_id': senderId,
      'file_path': filePath,
      'sender': sender,
      'user': user?.toJson(),
    };
  }

  LastMessage copyWith({
    int? id,
    int? conversationId,
    int? conversationMemberId,
    String? type,
    String? message,
    String? sendAt,
    String? readAt,
    String? status,
    bool? unsent,
    String? createdAt,
    String? updatedAt,
    int? senderId,
    String? filePath,
    dynamic sender,
    User? user,
  }) {
    return LastMessage(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      conversationMemberId: conversationMemberId ?? this.conversationMemberId,
      type: type ?? this.type,
      message: message ?? this.message,
      sendAt: sendAt ?? this.sendAt,
      readAt: readAt ?? this.readAt,
      status: status ?? this.status,
      unsent: unsent ?? this.unsent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      senderId: senderId ?? this.senderId,
      filePath: filePath ?? this.filePath,
      sender: sender ?? this.sender,
      user: user ?? this.user,
    );
  }
}

class ChatHomeConversationItem extends StatefulWidget {
  final ChatHomeConversationItemModel itemModel;
  final double? padding;
  final Widget? trailing;
  const ChatHomeConversationItem(
      {super.key, this.padding, required this.itemModel, this.trailing});

  @override
  State<ChatHomeConversationItem> createState() =>
      _ChatHomeConversationItemState();
}

class _ChatHomeConversationItemState extends State<ChatHomeConversationItem> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Member? otherUser = widget.itemModel.members
        ?.firstWhereOrNull((ele) => ele.userId != getCurrentUserId) as Member?;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          AvatarContainerOvershadowWidget(
            child: _buildAvatarImage(otherUser: otherUser ?? Member()),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  (widget.itemModel.isGroup == true) 
                  ? (widget.itemModel.name).toString()
                  :   otherUser?.user?.fullnameNe ??
                      otherUser?.user?.fullnameEn ??
                      otherUser?.user?.name ??
                      ""
                ,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Text(
                  (widget.itemModel.lastMessage?.filePath ?? "").isNotEmpty
                      ? "Sent you a file."
                      : widget.itemModel.lastMessage?.message ??
                          "Send your first message...",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      letterSpacing: .2,
                      fontSize: 14.sp,
                      color: widget.itemModel.lastMessage?.senderId
                                      .toString() !=
                                  getCurrentUserId.toString() &&
                              widget.itemModel.lastMessage?.senderId != null &&
                              (widget.itemModel.lastMessage?.readAt == null)
                          ? AppColors.blackColor.lightModeColor
                          : null,
                      fontWeight: widget.itemModel.lastMessage?.senderId !=
                                  getCurrentUserId &&
                              widget.itemModel.lastMessage?.senderId != null &&
                              (widget.itemModel.lastMessage?.readAt == null)
                          ? FontWeight.bold
                          : null),
                )
                // Text(),
              ],
            ),
          ),
          Column(
            children: [
              // to show nothing if no msg is sent yet
              if (widget.itemModel.lastMessage?.senderId != null) ...{
                // if message is sending
                if (widget.itemModel.lastMessage?.senderId.toString() ==
                    getCurrentUserId.toString()) ...{
                  if ((widget.itemModel.lastMessage?.readAt != null)) ...{
                    SvgPicture.asset(
                      AssetSource.chatAssetsSource.chatSeen,
                      color: AppColors.primaryColor.lightModeColor,
                    )
                  } else ...{
                    SvgPicture.asset(
                      AssetSource.chatAssetsSource.chatDelievered,
                      color: AppColors.primaryColor.lightModeColor,
                    )
                  }
                  // if message is receiving
                } else if (widget.itemModel.lastMessage?.senderId.toString() !=
                    getCurrentUserId.toString()) ...{
                  if ((widget.itemModel.lastMessage?.readAt == null) &&
                      (widget.itemModel.unreadCount ?? 0) > 0)
                    Container(
                      padding: EdgeInsets.all(6.h),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryColor.lightModeColor,
                      ),
                      child: Center(
                        child: Text(
                          (widget.itemModel.unreadCount ?? '').toString(),
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.whiteColor.lightModeColor,
                                    fontSize: 15.sp,
                                    // fontWeight:
                                  ),
                        ),
                      ),
                    ),
                },
              }
            ],
          ),
          SizedBox(
            width: 5.w,
          ),
          // if (widget.trailing != null) widget.trailing!,
          Text(
            (widget.itemModel.lastMessage?.sendAt ?? "").isNotEmpty
                ? DateTimeUtils.chatTime(
                    (widget.itemModel.lastMessage?.sendAt ?? "").toString(),
                  )
                : "",
          )
        ],
      ),
    );
  }

  Widget _buildAvatarImage({required Member otherUser}) {
    // if (widget.itemModel.isGroupChat) {
    //   if (widget.itemModel.groupImage != null) {
    //     return _buildNetworkImage(
    //       imageUrl: widget.itemModel.groupImage!,
    //       cachedKey: widget.itemModel.conversationId,
    //     );
    //   } else {
    //     return GroupChatDefaultImage(
    //       userPhotoList: widget.itemModel.groupUsersImage,
    //     );
    //   }
    // } else {
    if ((otherUser.user?.imagePath ?? "").isNotEmpty) {
      return _buildNetworkImage(
          imageUrl: otherUser.user?.imagePath,
          name: (otherUser.user?.fullnameEn ?? otherUser.user?.name ?? "user"));
    } else {
      return _nameDisplayWidget(
          name: (otherUser.user?.fullnameEn ?? otherUser.user?.name ?? "user"));
    }
    // }
  }

  Widget _nameDisplayWidget({required String name}) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.blueColor.lightModeColor,
      ),
      height: 40.h,
      width: 40.w,
      child: Center(
        child: Text(
          name.substring(0, 1),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor.lightModeColor,
              ),
        ),
      ),
    );
  }

  Widget _buildNetworkImage({
    String? imageUrl,
    String? name,
  }) {
    return CachedNetworkImage(
      imageUrl: imageUrl ?? '',
      height: 40.h,
      width: 40.w,
      placeholder: (_, __) => _nameDisplayWidget(name: name ?? 'User'),
      errorWidget: (context, url, error) =>
          _nameDisplayWidget(name: name ?? 'User'),
    );
  }
}
