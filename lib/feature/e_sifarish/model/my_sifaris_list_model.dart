class MySifarisListModel {
  int? appliedSifarishId;
  String? servicename;
  String? applicantnameNp;
  String? sifarishstatus;
  String? applicationDateBs;
  int? sifarishStatus;
  int? paymentStatusId;
  String? paymentStatus;
  bool? approvalStatus;
  String? downloadPath;
  String? receiptPath;

  int? applyWard;

  MySifarisListModel(
      {this.appliedSifarishId,
      this.servicename,
      this.applicantnameNp,
      this.paymentStatusId,
      this.sifarishstatus,
      this.applicationDateBs,
      this.receiptPath,
      this.sifarishStatus,
      this.paymentStatus,
      this.approvalStatus,
      this.downloadPath,
      this.applyWard});

  MySifarisListModel.fromJson(Map<String, dynamic> json) {
    appliedSifarishId = json['appliedSifarish_id'];
    paymentStatusId = json['payment_status_id'];
    servicename = json['servicename'];
    applicantnameNp = json['applicantname_np'];
    sifarishstatus = json['sifarishstatus'];
    applicationDateBs = json['application_date_bs'];
    sifarishStatus = json['sifarish_status'];
    paymentStatus = json['payment_status'];
    approvalStatus = json['approval_status'];
    receiptPath = json['payment_receipt_path'];
    downloadPath = json['download_path'];
    applyWard = json['apply_ward'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['appliedSifarish_id'] = this.appliedSifarishId;
    data['servicename'] = this.servicename;
    data['payment_status_id'] = this.paymentStatusId;
    data['applicantname_np'] = this.applicantnameNp;
    data['sifarishstatus'] = this.sifarishstatus;
    data['application_date_bs'] = this.applicationDateBs;
    data['sifarish_status'] = this.sifarishStatus;
    data['payment_status'] = this.paymentStatus;
    data['approval_status'] = this.approvalStatus;
    data['download_path'] = this.downloadPath;
    data['apply_ward'] = this.applyWard;
    return data;
  }
}
