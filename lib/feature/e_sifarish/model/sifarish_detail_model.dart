class SifarishDetailModel {
  ApplicantBasicInfo? applicantBasicInfo;
  List<ApplicantDocInfo>? applicantDocInfo;
  Map<String, dynamic>? applicantSifarisInfo;

  SifarishDetailModel({this.applicantBasicInfo, this.applicantDocInfo});

  SifarishDetailModel.fromJson(Map<String, dynamic> json) {
    applicantBasicInfo = json['applicantBasicInfo'] != null
        ? new ApplicantBasicInfo.fromJson(json['applicantBasicInfo'])
        : null;
    if (json['applicantDocInfo'] != null) {
      applicantDocInfo = <ApplicantDocInfo>[];
      json['applicantDocInfo'].forEach((v) {
        applicantDocInfo!.add(new ApplicantDocInfo.fromJson(v));
      });
    }
    if (json["applicantsifarishInfo"] != null) {
      this.applicantSifarisInfo = json['applicantsifarishInfo'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.applicantBasicInfo != null) {
      data['applicantBasicInfo'] = this.applicantBasicInfo!.toJson();
    }
    if (this.applicantDocInfo != null) {
      data['applicantDocInfo'] =
          this.applicantDocInfo!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ApplicantBasicInfo {
  String? applicantNameNp;
  String? citizenshipNumber;
  String? citizenshipIssuedDateBs;
  String? citizenshipIssuedDistrictId;

  ApplicantBasicInfo(
      {this.applicantNameNp,
      this.citizenshipNumber,
      this.citizenshipIssuedDateBs,
      this.citizenshipIssuedDistrictId});

  ApplicantBasicInfo.fromJson(Map<String, dynamic> json) {
    applicantNameNp = json['applicant_name_np'];
    citizenshipNumber = json['citizenship_number'];
    citizenshipIssuedDateBs = json['citizenship_issued_date_bs'];
    citizenshipIssuedDistrictId = json['citizenship_issued_district_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['applicant_name_np'] = this.applicantNameNp;
    data['citizenship_number'] = this.citizenshipNumber;
    data['citizenship_issued_date_bs'] = this.citizenshipIssuedDateBs;
    data['citizenship_issued_district_id'] = this.citizenshipIssuedDistrictId;
    return data;
  }
}

class ApplicantDocInfo {
  String? key;
  String? labelNp;
  String? labelEn;
  FilePath? filePath;
  String? status;
  dynamic remarks;
  String? type;
  String? fiscalYearCode;
  String? receiptNo;
  String? receiptDateBS;

  ApplicantDocInfo(
      {this.key,
      this.labelNp,
      this.labelEn,
      this.filePath,
      this.status,
      this.remarks});

  ApplicantDocInfo.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    labelNp = json['label_np'];
    labelEn = json['label_en'];
    filePath = json['file_path'] != null
        ? new FilePath.fromJson(json['file_path'])
        : null;
    status = json['status'];
    remarks = json['remarks'];
    type = json['type'];
    fiscalYearCode = json['fiscal_year_code'];
    receiptNo = json['receipt_no'];
    receiptDateBS = json['receipt_date_bs'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['key'] = this.key;
    data['label_np'] = this.labelNp;
    data['label_en'] = this.labelEn;
    if (this.filePath != null) {
      data['file_path'] = this.filePath!.toJson();
    }
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    return data;
  }
}

class FilePath {
  String? path1;

  FilePath({this.path1});

  FilePath.fromJson(Map<String, dynamic> json) {
    path1 = json['path_1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['path_1'] = this.path1;
    return data;
  }
}
