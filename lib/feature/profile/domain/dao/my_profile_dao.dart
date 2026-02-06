import 'dart:io';

class MyProfileDao {
  String? type;
  String? role;

  String? fullname;
  String? fullnameNe;
  String? mobileNo;
  String? email;
  int? userId;
  String? address;
  int? genderId;
  String? imagePath;
  String? gunasoRole;
  File? file;
  bool? hasKycVerified;
  String? wardNo;

  MyProfileDao({
    this.type,
    this.fullname,
    this.fullnameNe,
    this.mobileNo,
    this.address,
    this.genderId,
    this.imagePath,
    this.userId,
    this.gunasoRole,
    this.file,
    this.hasKycVerified = false,
    this.email,
    this.wardNo,
  });

  MyProfileDao.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    fullname = json['fullname_en'] ?? json['fullname'];
    fullnameNe = json['fullname_ne'];
    mobileNo = json['mobile_no'];
    address = json['address'];
    genderId = json['gender_id'];
    imagePath = json['image_path'];
    gunasoRole = json['gunaso_role'];

    role = json['role'];
    email = json['email'];
    userId = json['user_id'];
    hasKycVerified = json['kyc_verified'];
    wardNo = json['ward_no']?.toString();
    // wardNo = (json['ward_no'] != null && json['ward_no'].isNotEmpty)
    //     ? int.tryParse(json['ward_no'].toString())
    //     : null;
  
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    if (type != null) {
      data['type'] = type;
    }
    if (fullname != null) {
      data['fullname_en'] = fullname;
    }
    if (fullnameNe != null) {
      data['fullname_ne'] = fullnameNe;
    }
    if (mobileNo != null) {
      data['mobile_no'] = mobileNo;
    }
    if (email != null) {
      data['email'] = email;
    }
    if (address != null) {
      data['address'] = address;
    }
    if (genderId != null) {
      data['gender_id'] = genderId;
    }
    if (file != null) {
      data['image'] = file;
    }
    if(imagePath != null){
      data['image_path'] = imagePath;
    }
    if (gunasoRole != null) {
      data['gunaso_role'] = gunasoRole;
    }
    if (role != null) {
      data['role'] = role;
    }

    return data;
  }
}
