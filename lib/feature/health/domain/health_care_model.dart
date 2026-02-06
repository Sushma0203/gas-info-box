import 'package:gas_flutter/feature/home/domain/model/ward_detail_dao.dart';

class HealthCareModel {
  int? id;
  String? nameNp;
  String? nameEn;
  String? asset;

  HealthCareInfoDao? healthCareInfo;

//ward
  bool? isForWard;
  int? wardNo;

  HealthCareModel({
    this.id,
    this.nameNp,
    this.nameEn,
    this.asset,
    this.healthCareInfo,
    this.isForWard = false,
    this.wardNo,
  });

  HealthCareModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameNp = json['name_np'];
    nameEn = json['name_en'];
    asset = json['image_path'] ?? json['logo_path'];

    healthCareInfo =
        json['info'] != null ? HealthCareInfoDao.fromJson(json['info']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title_np'] = this.nameNp;
    data['title_en'] = this.nameEn;
    data['asset'] = this.asset;

    return data;
  }
}

class HealthCareInfoDao {
  dynamic address;
  dynamic contactNo;
  dynamic email;
  dynamic fax;
  dynamic slogan;
  String? logoPath;
  String? imagePath;
  int? branchHeadId;
  BranchHead? branchHead;

  HealthCareInfoDao(
      {this.address,
      this.contactNo,
      this.email,
      this.fax,
      this.slogan,
      this.logoPath,
      this.imagePath,
      this.branchHeadId,
      this.branchHead});

  HealthCareInfoDao.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    contactNo = json['contact_no'];
    email = json['email'];
    fax = json['fax'];
    slogan = json['slogan'];
    logoPath = json['logo_path'];
    imagePath = json['image_path'];
    branchHeadId = json['branch_head_id'];
    branchHead = json['branch_head'] != null
        ? new BranchHead.fromJson(json['branch_head'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['address'] = this.address;
    data['contact_no'] = this.contactNo;
    data['email'] = this.email;
    data['fax'] = this.fax;
    data['slogan'] = this.slogan;
    data['logo_path'] = this.logoPath;
    data['image_path'] = this.imagePath;
    data['branch_head_id'] = this.branchHeadId;
    if (this.branchHead != null) {
      data['branch_head'] = this.branchHead!.toJson();
    }
    return data;
  }
}

class BranchHead {
  int? id;
  String? fullnameNe;
  String? fullname;
  String? phoneNumber;
  String? postEn;
  String? postNe;
  Designation? designation;

  BranchHead({
    this.id,
    this.fullnameNe,
    this.fullname,
    this.phoneNumber,
    this.designation,
  });

  BranchHead.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullnameNe = json['fullname_ne'];
    fullname = json['fullname'];
    phoneNumber = json['phone_number'];
    postEn = json['post_en'];
    postNe = json['post_ne'];
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullname_ne'] = this.fullnameNe;
    data['fullname'] = this.fullname;
    data['phone_number'] = this.phoneNumber;
    return data;
  }
}
