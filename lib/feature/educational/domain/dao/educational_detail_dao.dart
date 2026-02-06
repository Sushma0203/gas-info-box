class HealthDetailDao {
  List<Services>? services;
  List<Employee>? employee;

  HealthDetailDao({this.services, this.employee});

  HealthDetailDao.fromJson(Map<String, dynamic> json) {
    if (json['services'] != null &&
        json['services'] is Map &&
        json['services']['data'] != null) {
      services = <Services>[];
      json['services']['data'].forEach((v) {
        services!.add(new Services.fromJson(v));
      });
    }
    if (json['employee'] != null &&
        json['employee'] is Map &&
        json['employee']['data'] != null) {
      employee = <Employee>[];
      json['employee']['data'].forEach((v) {
        employee!.add(new Employee.fromJson(v));
      });
    }
  }
}

class Services {
  int? id;
  int? hcId;
  String? name;
  String? nameNe;
  int? palikaId;
  dynamic code;
  bool? status;
  String? fiscalYearId;
  bool? isFree;
  dynamic serviceMonth;
  dynamic serviceWeek;
  int? serviceDay;
  int? serviceHour;
  dynamic serviceResponsibilityDepartmentId;
  String? serviceResponsibilityRelatedPersonId;
  String? serviceCharge;
  dynamic serviceProvideOffice;
  String? serviceProvideRoomNo;
  dynamic serviceProvideContactNo;
  dynamic serviceRelatedComplaintOfficer;
  dynamic serviceRelatedComplaintComment;
  dynamic serviceRelatedLinkInfo;
  String? serviceTakenTypeId;
  dynamic serviceRelatedDocumentInfo;
  dynamic serviceRelatedFile;
  dynamic serviceRelatedLink;
  int? createdBy;
  int? updatedBy;
  dynamic deletedBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  String? addedByType;
  dynamic serviceReceivedWardNo;
  String? remarks;
  dynamic serviceResponsibilityRelatedPerson;
  dynamic serviceRelatedComplaintOfficerName;
  String? serviceProcess;
  String? serviceOpenTime;
  List<String>? responsiblePersons;

  Services(
      {this.id,
      this.hcId,
      this.name,
      this.nameNe,
      this.palikaId,
      this.code,
      this.status,
      this.fiscalYearId,
      this.isFree,
      this.serviceMonth,
      this.serviceWeek,
      this.serviceDay,
      this.serviceHour,
      this.serviceResponsibilityDepartmentId,
      this.serviceResponsibilityRelatedPersonId,
      this.serviceCharge,
      this.serviceProvideOffice,
      this.serviceProvideRoomNo,
      this.serviceProvideContactNo,
      this.serviceRelatedComplaintOfficer,
      this.serviceRelatedComplaintComment,
      this.serviceRelatedLinkInfo,
      this.serviceTakenTypeId,
      this.serviceRelatedDocumentInfo,
      this.serviceRelatedFile,
      this.serviceRelatedLink,
      this.createdBy,
      this.updatedBy,
      this.deletedBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.addedByType,
      this.serviceReceivedWardNo,
      this.remarks,
      this.serviceResponsibilityRelatedPerson,
      this.serviceRelatedComplaintOfficerName,
      this.serviceProcess,
      this.serviceOpenTime,
      this.responsiblePersons});

  Services.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    hcId = json['hc_id'];
    name = json['name'];
    nameNe = json['name_ne'];
    palikaId = json['palika_id'];
    code = json['code'];
    status = json['status'];
    fiscalYearId = json['fiscal_year_id'];
    isFree = json['is_free'];
    serviceMonth = json['service_month'];
    serviceWeek = json['service_week'];
    serviceDay = json['service_day'];
    serviceHour = json['service_hour'];
    serviceResponsibilityDepartmentId =
        json['service_responsibility_department_id'];
    serviceResponsibilityRelatedPersonId =
        json['service_responsibility_related_person_id'];
    serviceCharge = json['service_charge'];
    serviceProvideOffice = json['service_provide_office'];
    serviceProvideRoomNo = json['service_provide_room_no'];
    serviceProvideContactNo = json['service_provide_contact_no'];
    serviceRelatedComplaintOfficer = json['service_related_complaint_officer'];
    serviceRelatedComplaintComment = json['service_related_complaint_comment'];
    serviceRelatedLinkInfo = json['service_related_link_info'];
    serviceTakenTypeId = json['service_taken_type_id'];
    serviceRelatedDocumentInfo = json['service_related_document_info'];
    serviceRelatedFile = json['service_related_file'];
    serviceRelatedLink = json['service_related_link'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedBy = json['deleted_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    addedByType = json['added_by_type'];
    serviceReceivedWardNo = json['service_received_ward_no'];
    remarks = json['remarks'];
    serviceResponsibilityRelatedPerson =
        json['service_responsibility_related_person'];
    serviceRelatedComplaintOfficerName =
        json['service_related_complaint_officer_name'];
    serviceProcess = json['service_process'];
    serviceOpenTime = json['service_open_time'];
    responsiblePersons = json['responsible_persons'].cast<String>();
  }
}

class Employee {
  int? id;
  String? palikaId;
  dynamic code;
  dynamic firstNameNp;
  int? hrDesignationId;
  dynamic middleNameNp;
  dynamic lastNameNp;
  dynamic firstNameEn;
  dynamic middleNameEn;
  dynamic lastNameEn;
  dynamic dobBs;
  dynamic dobAd;
  String? phoneNumber;
  String? email;
  dynamic wardNo;
  dynamic branchId;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  dynamic dataAccessType;
  dynamic signatureFile;
  dynamic employeeSanketNo;
  dynamic tipaniAccessType;
  dynamic createdBy;
  dynamic updatedBy;
  dynamic deletedBy;
  dynamic dataSource;
  String? photoUpload;
  dynamic photoUploadPath;
  String? name;
  String? nameNe;
  int? hcId;
  dynamic httpReferrer;

  Employee(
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
      this.name,
      this.nameNe,
      this.hcId,
      this.httpReferrer});

  Employee.fromJson(Map<String, dynamic> json) {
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
    phoneNumber = json['phone_number'];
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
    name = json['name'];
    nameNe = json['name_ne'];
    hcId = json['hc_id'];
    httpReferrer = json['http_referrer'];
  }
}
