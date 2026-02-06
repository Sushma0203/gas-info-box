import 'package:gas_flutter/feature/home/domain/model/ward_detail_dao.dart';

class WardDao {
  int? id;
  int? wardNo;
  String? slogan;
  String? phoneNo;
  String? email;
  bool? status;
  int? wardHeadId;
  String? image;
  WardHead? wardHead;
  String? addressEn;
  String? addressNp;
  String? latitude;
  String? longitude;

  WardDao(
      {this.id,
      this.wardNo,
      this.slogan,
      this.phoneNo,
      this.email,
      this.status,
      this.wardHeadId,
      this.image,
      this.wardHead});

  WardDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    wardNo = json['ward_no'];
    slogan = json['slogan'];
    phoneNo = json['phone_no'];
    email = json['email'];
    status = json['status'];
    wardHeadId = json['ward_head_id'];
    addressEn = json['address_en'];
    addressNp = json['address_np'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    image = json['image'];
    wardHead = json['ward_head'] != null
        ? new WardHead.fromJson(json['ward_head'])
        : null;
  }
}

class WardHead {
  int? id;
  String? name;
  String? nameNe;
  Designation? designation;

  WardHead({
    this.id,
    this.name,
    this.nameNe,
    this.designation,
  });

  WardHead.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    return data;
  }
}
