import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';

class PalikaInfoDao {
  int? id;
  String? name;
  String? nameNe;
  String? description;
  String? descriptionNe;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? wardCount;
  String? phone;
  String? mobile;
  String? email;
  String? website;
  String? address;
  String? addressNe;
  String? leftLogo;
  String? rightLogo;
  String? clientUrl;
  Slogan? slogan;
  String? landAreaDescriptionEn;
  String? landAreaDescriptionNe;
  List<VideoDao>? videos;
  List<VideoDao>? imageList;
  EmployeeDao? spokePerson;
  EmployeeDao? infoOfficer;

  PalikaInfoDao({
    this.id,
    this.name,
    this.nameNe,
    this.description,
    this.videos,
    this.imageList,
    this.descriptionNe,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.wardCount,
    this.phone,
    this.mobile,
    this.email,
    this.website,
    this.address,
    this.addressNe,
    this.leftLogo,
    this.rightLogo,
    this.clientUrl,
    this.landAreaDescriptionEn,
    this.landAreaDescriptionNe,
    this.slogan,
    this.spokePerson,
    this.infoOfficer,
  });

  PalikaInfoDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
    description = json['description'];
    descriptionNe = json['description_ne'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    wardCount = json['ward_count'];
    phone = json['phone'];
    mobile = json['mobile'];
    email = json['email'];
    website = json['website'];
    address = json['address'];
    addressNe = json['address_ne'];
    leftLogo = json['left_logo'];
    rightLogo = json['right_logo'];
    clientUrl = json['client_url'];
    slogan = json['slogan'] != null ? Slogan.fromJson(json['slogan']) : null;
    spokePerson = json['spoke_person'] != null
        ? EmployeeDao.fromJson(json['spoke_person'])
        : null;
    infoOfficer = json['info_officer'] != null
        ? EmployeeDao.fromJson(json['info_officer'])
        : null;

    landAreaDescriptionEn = json['land_area_description_en'];
    landAreaDescriptionNe = json['land_area_description_ne'];
    if (json['video_list'] != null) {
      videos = <VideoDao>[];
      json['video_list'].forEach((v) {
        videos!.add(VideoDao.fromJson(v));
      });
    }
    if (json['image_list'] != null) {
      imageList = <VideoDao>[];
      json['image_list'].forEach((v) {
        imageList!.add(VideoDao.fromJson(v));
      });
    }
  }
}

class Slogan {
  String? english;
  String? nepali;

  Slogan({this.english, this.nepali});

  Slogan.fromJson(Map<String, dynamic> json) {
    english = json['np'];
    nepali = json['en'];
  }
}
