import 'package:gas_flutter/feature/admin/feature/gunaso/domain/dao/gunaso_forward_member_dao.dart';

class GunasoDetailDao {
  int? id;
  String? fullName;
  String? address;
  String? mobileNo;
  String? email;
  String? latitude;
  String? longitude;
  int? palikaId;
  String? description;
  String? filePath;
  String? status;
  List<TimelineDao>? handoverHistories;
  bool? hasForWardAccess;

  bool? isForUpdate;

  GunasoDetailDao({
    this.id,
    this.fullName,
    this.address,
    this.mobileNo,
    this.email,
    this.latitude,
    this.longitude,
    this.palikaId,
    this.description,
    this.filePath,
    this.status,
    this.handoverHistories,
    this.isForUpdate = false,
    this.hasForWardAccess,
  });

  GunasoDetailDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    address = json['address'];
    mobileNo = json['mobile_no'];
    email = json['email'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    palikaId = json['palika_id'];
    description = json['description'];
    filePath = json['file_path'] is String ? json['file_path'] : null;
    status = json['status'];
    hasForWardAccess = json['has_forward_access'] ?? false;

    if (json['handover_histories'] != null) {
      handoverHistories = <TimelineDao>[];
      json['handover_histories'].forEach((v) {
        handoverHistories!.add(TimelineDao.fromJson(v));
      });
    }
  }

  // copywith /

  GunasoDetailDao copyWith({
    int? id,
    String? fullName,
    String? address,
    String? mobileNo,
    String? email,
    String? latitude,
    String? longitude,
    int? palikaId,
    String? description,
    String? filePath,
    String? status,
    List<TimelineDao>? handoverHistories,
    bool? isForUpdate,
    bool? hasForWardAccess,
  }) {
    return GunasoDetailDao(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      address: address ?? this.address,
      mobileNo: mobileNo ?? this.mobileNo,
      email: email ?? this.email,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      palikaId: palikaId ?? this.palikaId,
      description: description ?? this.description,
      filePath: filePath ?? this.filePath,
      status: status ?? this.status,
      handoverHistories: handoverHistories ?? this.handoverHistories,
      isForUpdate: isForUpdate ?? this.isForUpdate,
      hasForWardAccess: hasForWardAccess ?? this.hasForWardAccess,
    );
  }
}

class TimelineDao {
  int? id;
  int? complaintId;
  int? fromUserId;
  int? toUserId;
  int? processStatusId;
  String? status;
  String? handoverReason;
  String? createdAt;
  String? updatedAt;
  GunasoUserDao? fromUser;
  GunasoUserDao? toUser;

  TimelineDao(
      {this.id,
      this.complaintId,
      this.fromUserId,
      this.toUserId,
      this.processStatusId,
      this.status,
      this.handoverReason,
      this.createdAt,
      this.updatedAt,
      this.fromUser,
      this.toUser});

  TimelineDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    complaintId = json['complaint_id'];
    fromUserId = json['from_user_id'];
    toUserId = json['to_user_id'];
    processStatusId = json['process_status_id'];
    status = json['status'];
    handoverReason = json['handover_reason'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    fromUser = json['from_user'] != null
        ? GunasoUserDao.fromJson(json['from_user'])
        : null;
    toUser = json['to_user'] != null
        ? GunasoUserDao.fromJson(json['to_user'])
        : null;
    ;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['complaint_id'] = this.complaintId;
    data['from_user_id'] = this.fromUserId;
    data['to_user_id'] = this.toUserId;
    data['process_status_id'] = this.processStatusId;
    data['status'] = this.status;
    data['handover_reason'] = this.handoverReason;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;

    data['to_user'] = this.toUser;
    return data;
  }
}
