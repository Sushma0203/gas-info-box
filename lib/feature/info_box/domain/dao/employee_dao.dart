class EmployeeDao {
  int? id;
  String? palikaId;
  String? code;
  String? firstNameNp;
  int? hrDesignationId;
  String? middleNameNp;
  String? lastNameNp;
  String? firstNameEn;
  String? middleNameEn;
  String? lastNameEn;
  String? dobBs;
  String? dobAd;
  String? phoneNumber;
  String? email;
  int? wardNo;
  int? branchId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? dataAccessType;
  String? signatureFile;
  String? employeeSanketNo;
  String? tipaniAccessType;
  String? createdBy;
  String? updatedBy;
  String? deletedBy;
  String? dataSource;
  String? photoUpload;
  String? photoUploadPath;
  String? fullname;
  String? fullnameNe;
  bool? status;
  String? sakhaWard;
  Designation? designation;
  Designation? branch;

  EmployeeDao(
      {this.id,
      this.palikaId,
      this.code,
      this.firstNameNp,
      this.hrDesignationId,
      this.middleNameNp,
      this.lastNameNp,
      this.firstNameEn,
      this.middleNameEn,
      this.lastNameEn,
      this.dobBs,
      this.dobAd,
      this.phoneNumber,
      this.email,
      this.wardNo,
      this.branchId,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.dataAccessType,
      this.signatureFile,
      this.employeeSanketNo,
      this.tipaniAccessType,
      this.createdBy,
      this.updatedBy,
      this.deletedBy,
      this.dataSource,
      this.photoUpload,
      this.photoUploadPath,
      this.fullname,
      this.fullnameNe,
      this.status,
      this.sakhaWard,
      this.designation,
      this.branch});

  EmployeeDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    palikaId = json['palika_id'];
    code = json['code'];
    firstNameNp = json['first_name_np'];
    hrDesignationId = json['hr_designation_id'];
    middleNameNp = json['middle_name_np'];
    lastNameNp = json['last_name_np'];
    firstNameEn = json['first_name_en'];
    middleNameEn = json['middle_name_en'];
    lastNameEn = json['last_name_en'];
    dobBs = json['dob_bs'];
    dobAd = json['dob_ad'];
    phoneNumber = json['phone_number'] ?? json['mobile'];
    email = json['email'];
    wardNo = json['ward_no'];
    branchId = json['branch_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    dataAccessType = json['data_access_type'];
    signatureFile = json['signature_file'];
    employeeSanketNo = json['employee_sanket_no'];
    tipaniAccessType = json['tipani_access_type'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedBy = json['deleted_by'];
    dataSource = json['data_source'];
    photoUpload = json['photo_upload'];
    photoUploadPath = json['photo_upload_path'];
    fullname = json['name'];
    fullnameNe = json['name_ne'];
    status = json['status'];
    sakhaWard = json['sakha_ward'];
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
    branch = json['branch'] != null
        ? new Designation.fromJson(json['branch'])
        : null;
  }
}

class Designation {
  int? id;
  String? nameEn;
  String? nameNe;

  Designation({this.id, this.nameEn, this.nameNe});

  Designation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameEn = json['name_en'];
    nameNe = json['name_ne'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name_en'] = this.nameEn;
    data['name_ne'] = this.nameNe;
    return data;
  }
}
