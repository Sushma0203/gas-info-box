class GunasoUserDao {
  int? id;
  String? name;
  String? email;
  dynamic emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  int? palikaId;
  String? wardNo;
  dynamic branchId;
  int? employeeId;
  dynamic representativeId;
  dynamic isBranchUser;
  dynamic isWardUser;
  String? mobileNo;
  String? userType;
  dynamic genderId;
  dynamic address;
  dynamic imagePath;
  dynamic fullnameEn;
  dynamic fullnameNe;
  dynamic status;
  dynamic userInfoId;
  bool? isGunasoAdministrator;
  bool? isGunasoAdmin;
  bool? isGunasoOperator;

  GunasoUserDao(
      {this.id,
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
      this.isGunasoOperator});

  GunasoUserDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    palikaId = json['palika_id'];
    wardNo = json['ward_no'];
    branchId = json['branch_id'];
    employeeId = json['employee_id'];
    representativeId = json['representative_id'];
    isBranchUser = json['is_branch_user'];
    isWardUser = json['is_ward_user'];
    mobileNo = json['mobile_no'];
    userType = json['user_type'];
    genderId = json['gender_id'];
    address = json['address'];
    imagePath = json['image_path'];
    fullnameEn = json['fullname_en'];
    fullnameNe = json['fullname_ne'];
    status = json['status'];
    userInfoId = json['user_info_id'];
    isGunasoAdministrator = json['is_gunaso_administrator'];
    isGunasoAdmin = json['is_gunaso_admin'];
    isGunasoOperator = json['is_gunaso_operator'];
  }
}
