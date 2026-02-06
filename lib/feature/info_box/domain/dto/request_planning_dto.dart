import 'dart:io';

class RequestPlanningDto {
  String? wardNo;
  String? yojanaAddress;
  String? serviceAreaId;
  String? programLevelId;
  String? beneficiaryList;
  String? sifarisDescription;
  String? budget;
  String? isOldYojana;
  File? documentUpload;
  String? mobileNo;
  String? yojanaDescription;

  Map<String, dynamic> toJson() => {
        'ward_no': wardNo,
        'yojana_address': yojanaAddress,
        'service_area_id': serviceAreaId,
        'program_level_id': programLevelId,
        'beneficiary_list': beneficiaryList,
        'sifaris_description': sifarisDescription,
        'budget': budget,
        'is_old_yojana': isOldYojana,
        'mobile_no': mobileNo,
        'yojana_description': yojanaDescription,
      };

  RequestPlanningDto({
    this.wardNo,
    this.yojanaAddress,
    this.serviceAreaId,
    this.programLevelId,
    this.beneficiaryList,
    this.sifarisDescription,
    this.budget,
    this.isOldYojana,
    this.documentUpload,
    this.mobileNo,
    this.yojanaDescription,
  });
}
