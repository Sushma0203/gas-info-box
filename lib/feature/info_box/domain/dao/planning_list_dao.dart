class PlanningListDao {
  int? id;
  String? entityType;
  String? branchId;
  String? wardNo;
  String? yojanaAddress;
  int? serviceAreaId;
  int? programLevelId;
  String? beneficiaryList;
  String? sifarisDescription;
  String? budget;
  bool? isOldYojana;
  String? documentUpload;
  String? department;
  ServiceArea? serviceArea;
  ServiceArea? programLevel;

  PlanningListDao(
      {this.id,
      this.entityType,
      this.branchId,
      this.wardNo,
      this.yojanaAddress,
      this.serviceAreaId,
      this.programLevelId,
      this.beneficiaryList,
      this.sifarisDescription,
      this.budget,
      this.isOldYojana,
      this.documentUpload,
      this.department,
      this.serviceArea,
      this.programLevel});

  PlanningListDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    entityType = json['entity_type'];
    branchId = json['branch_id'];
    wardNo = json['ward_no'];
    yojanaAddress = json['yojana_address'];
    serviceAreaId = json['service_area_id'];
    programLevelId = json['program_level_id'];
    beneficiaryList = json['beneficiary_list'];
    sifarisDescription = json['sifaris_description'];
    budget = json['budget'];
    isOldYojana = json['is_old_yojana'];
    documentUpload = json['document_upload'];
    department = json['department'];
    serviceArea = json['service_area'] != null
        ? new ServiceArea.fromJson(json['service_area'])
        : null;
    programLevel = json['program_level'] != null
        ? new ServiceArea.fromJson(json['program_level'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['entity_type'] = this.entityType;
    data['branch_id'] = this.branchId;
    data['ward_no'] = this.wardNo;
    data['yojana_address'] = this.yojanaAddress;
    data['service_area_id'] = this.serviceAreaId;
    data['program_level_id'] = this.programLevelId;
    data['beneficiary_list'] = this.beneficiaryList;
    data['sifaris_description'] = this.sifarisDescription;
    data['budget'] = this.budget;
    data['is_old_yojana'] = this.isOldYojana;
    data['document_upload'] = this.documentUpload;
    data['department'] = this.department;
    if (this.serviceArea != String) {
      data['service_area'] = this.serviceArea!.toJson();
    }
    if (this.programLevel != String) {
      data['program_level'] = this.programLevel!.toJson();
    }
    return data;
  }
}

class ServiceArea {
  int? id;
  String? name;
  String? nameNe;

  ServiceArea({this.id, this.name, this.nameNe});

  ServiceArea.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    return data;
  }
}
