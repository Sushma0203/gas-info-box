class DeparmentServiceModel {
  int? id;
  String? nameNp;
  String? nameEn;
  bool? isFree;
  dynamic serviceMonth;
  dynamic serviceWeek;
  ServiceProcess? serviceProcess;

  dynamic serviceDay;
  dynamic serviceHour;
  dynamic serviceCharge;
  dynamic serviceResponsibilityDepartmentId;
  String? remarks;
  dynamic serviceProvideOffice;
  String? serviceResponsiblePerson;
  String? serviceRoom;

  String? timelineNp;
  String? documentType;
  List<String>? documentTypesInfo;

  DeparmentServiceModel({
    this.id,
    this.nameNp,
    this.nameEn,
    this.serviceResponsiblePerson,
    this.isFree,
    this.serviceMonth,
    this.serviceWeek,
    this.serviceDay,
    this.serviceHour,
    this.serviceCharge,
    this.serviceResponsibilityDepartmentId,
    this.remarks,
    this.serviceProvideOffice,
    this.documentType,
    this.documentTypesInfo,
    this.timelineNp,
    this.serviceProcess,
    this.serviceRoom,
  });

  DeparmentServiceModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameNp = json['name_np'] ?? json['name_ne'];
    nameEn = json['name_en'] ?? json['name'];
    isFree = json['is_free'];
    serviceMonth = json['service_month'];
    serviceWeek = json['service_week'];
    serviceDay = json['service_day'];
    serviceHour = json['service_hour'];
    serviceCharge = json['service_charge'];
    serviceResponsiblePerson = json['service_responsible_person'];
    serviceResponsibilityDepartmentId =
        json['service_responsibility_department_id'];
    remarks = json['remarks'];
    serviceProvideOffice = json['service_provide_office'];
    documentType = json['document_type'];
    documentTypesInfo = json['document_types_info'] != null
        ? List<String>.from(json['document_types_info'])
        : null;
    timelineNp = json['timeline_np'] ?? json['service_open_time'];
    serviceProcess = json['service_process'] is String
        ? ServiceProcess.fromJson({
            'name_np': [json['service_process']],
            'name_en': [json['service_process']],
          })
        : json['service_process'] is Map
            ? ServiceProcess.fromJson(json['service_process'])
            : null;

    serviceRoom = json['service_provide_room'];
  }
}

class ServiceProcess {
  List<String>? nameNp;
  List<String>? nameEn;

  ServiceProcess({this.nameNp, this.nameEn});

  ServiceProcess.fromJson(Map<String, dynamic> json) {
    nameNp = json['name_np']?.cast<String>();
    nameEn = json['name_en']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name_np'] = this.nameNp;
    data['name_en'] = this.nameEn;
    return data;
  }
}
