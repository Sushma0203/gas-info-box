
class SifarisSubtypeModel {
  int? id;
  int? serviceTypeId;
  String? nameEn;
  String? nameNp;
  bool? isCitizenshipRequired;
  bool? isTaxcodeRequired;
  String? sifarisChargeType;
  int? chargeTypeId;
  bool? status;

  SifarisSubtypeModel(
      {this.id,
        this.serviceTypeId,
        this.nameEn,
        this.nameNp,
        this.isCitizenshipRequired,
        this.isTaxcodeRequired,
        this.sifarisChargeType,
        this.chargeTypeId,
        this.status});

  SifarisSubtypeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serviceTypeId = json['service_type_id'];
    nameEn = json['name_en'];
    nameNp = json['name_np'];
    isCitizenshipRequired = json['is_citizenship_required'];
    isTaxcodeRequired = json['is_taxcode_required'];
    sifarisChargeType = json['sifaris_charge_type'];
    chargeTypeId = json['charge_type_id'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['service_type_id'] = this.serviceTypeId;
    data['name_en'] = this.nameEn;
    data['name_np'] = this.nameNp;
    data['is_citizenship_required'] = this.isCitizenshipRequired;
    data['is_taxcode_required'] = this.isTaxcodeRequired;
    data['sifaris_charge_type'] = this.sifarisChargeType;
    data['charge_type_id'] = this.chargeTypeId;
    data['status'] = this.status;
    return data;
  }
}