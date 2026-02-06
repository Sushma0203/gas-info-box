import 'package:gas_flutter/feature/auth/domain/model/auth_dao.dart';

class RepresentiveDao {
  List<PalikaLevel>? palikaLevel;
  List<WardLevel>? wardLevel;

  RepresentiveDao({this.palikaLevel, this.wardLevel});

  RepresentiveDao.fromJson(Map<String, dynamic> json) {
    if (json['palika_level'] != null) {
      palikaLevel = <PalikaLevel>[];
      json['palika_level'].forEach((v) {
        palikaLevel!.add(PalikaLevel.fromJson(v));
      });
    }
    if (json['ward_level'] != null) {
      wardLevel = <WardLevel>[];
      json['ward_level'].forEach((v) {
        wardLevel!.add(WardLevel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.palikaLevel != null) {
      data['palika_level'] = this.palikaLevel!.map((v) => v.toJson()).toList();
    }
    if (this.wardLevel != null) {
      data['ward_level'] = this.wardLevel!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PalikaLevel {
  int? id;
  String? name;
  String? nameNe;
  String? mobile;
  String? email;
  int? hrDesignationId;
  String? perAddress;
  String? entityType;
  String? photoUploadPath;
  String? designationOrder;
  int? userId;
  Designation? designation;
  User? user;
  BranchHeadDao? branchHeadDao;

  PalikaLevel(
      {this.id,
      this.name,
      this.nameNe,
      this.mobile,
      this.email,
      this.hrDesignationId,
      this.perAddress,
      this.entityType,
      this.photoUploadPath,
      this.designationOrder,
      this.userId,
      this.designation,
      this.user,
      this.branchHeadDao});

  PalikaLevel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
    mobile = json['mobile'] ?? json['phone_number'];
    email = json['email'];
    hrDesignationId = json['hr_designation_id'];
    perAddress = json['per_address'];
    entityType = json['entity_type'];
    photoUploadPath = json['photo_upload_path'];
    designationOrder = json['designation_order']?.toString();
    userId = json['user_id'];
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    branchHeadDao =
        json['branch'] != null ? BranchHeadDao.fromJson(json['branch']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['hr_designation_id'] = this.hrDesignationId;
    data['per_address'] = this.perAddress;
    data['entity_type'] = this.entityType;
    data['photo_upload_path'] = this.photoUploadPath;
    data['designation_order'] = this.designationOrder;
    data['user_id'] = this.userId;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class Designation {
  int? id;
  String? name;
  String? nameNe;
  int? order;

  Designation({this.id, this.name, this.nameNe, this.order});

  Designation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
    order = json['order'] ?? json['display_order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    data['order'] = this.order;
    return data;
  }
}

class User {
  int? id;
  int? representativeId;

  User({this.id, this.representativeId});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    representativeId = json['representative_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = this.id;
    data['representative_id'] = this.representativeId;
    return data;
  }
}

class WardLevel {
  int? id;
  String? name;
  String? nameNe;
  String? mobile;
  String? email;
  int? hrDesignationId;
  String? perAddress;
  String? entityType;
  String? photoUploadPath;
  int? wardNo;
  Designation? designation;
  int? designationOrder;

  WardLevel(
      {this.id,
      this.name,
      this.nameNe,
      this.mobile,
      this.email,
      this.hrDesignationId,
      this.perAddress,
      this.entityType,
      this.photoUploadPath,
      this.wardNo,
      this.designationOrder,
      this.designation});

  WardLevel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
    mobile = json['mobile'] ?? json['phone_number'];
    email = json['email'];
    hrDesignationId = json['hr_designation_id'];
    perAddress = json['per_address'];
    entityType = json['entity_type'];
    photoUploadPath = json['photo_upload_path'];
    wardNo = json['ward_no'];
    designation = json['designation'] is String
        ? Designation.fromJson({'name': json['designation']})
        : json['designation'] != null
            ? Designation.fromJson(json['designation'])
            : null;
    designationOrder = json['designation_order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['hr_designation_id'] = this.hrDesignationId;
    data['per_address'] = this.perAddress;
    data['entity_type'] = this.entityType;
    data['photo_upload_path'] = this.photoUploadPath;
    data['ward_no'] = this.wardNo;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    return data;
  }
}

class BranchHeadDao {
  int? id;
  String? name;
  String? nameNe;
  int? order;

  BranchHeadDao({this.id, this.name, this.nameNe, this.order});

  BranchHeadDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
    order = json['order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    data['order'] = this.order;
    return data;
  }
}
