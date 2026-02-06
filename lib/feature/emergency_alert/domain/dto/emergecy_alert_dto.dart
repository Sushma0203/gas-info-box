import 'dart:io';

class EmergecyAlertDto {
  int? id;

  String? description;
  File? image;
  String? mobile;
  dynamic status;
  String? latitude;
  String? longitude;
  String? address;
  String? createdAt;
  int? incidentStatusId;

  File? videoFile;

  String? imagePath;
  String? videoPath;
  ProgressDao? progress;
  ProgressDao? alertType;
  bool? hasForWardAccess;

  EmergecyAlertDto({
    required this.id,
    required this.description,
    this.image,
    this.mobile,
    this.latitude,
    this.longitude,
    this.address,
    this.status,
    this.videoFile,
    this.createdAt,
    this.imagePath,
    this.incidentStatusId,
    this.videoPath,
    this.progress,
    this.alertType,
    this.hasForWardAccess,
  });

  Map<String, dynamic> toJson({
    bool isToRespond = false,
  }) {
    return {
      if (isToRespond) ...{
        "has_forward_access": hasForWardAccess,
        "alert_id": id,
        "remarks": description,
        "status": status,
      } else ...{
        "emergency_type_id": id,
        if (mobile != null) "mobile_no": mobile,
        "description": description,
        if (image != null) "image": image,
        'latitude': latitude,
        'longitude': longitude,
        'address': address,
        if (videoFile != null) "videos": videoFile,
      }
      // "image": image,
    };
  }

  EmergecyAlertDto.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    // emergencyTypeId = json['emergency_type_id'];
    address = json['address'];
    mobile = json['mobile_no'];
    imagePath = json['image'];
    videoPath = json['videos'];
    incidentStatusId = json['incident_status_id'];
    description = json['description'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    status = json['status'];
    hasForWardAccess = json['has_forward_access'];
    createdAt = json['created_at'];
    if (json['progress_status'] != null) {
      progress = ProgressDao.fromJson(json['progress_status']);
    } else {
      progress = null;
    }
    if (json['emergency_alert_type'] != null) {
      alertType = json['emergency_alert_type'] != null
          ? ProgressDao.fromJson(json['emergency_alert_type'])
          : null;
    }
  }
}

class ProgressDao {
  int? id;
  String? name;
  String? nameNe;

  ProgressDao({this.id, this.name, this.nameNe});

  ProgressDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    return data;
  }
}
