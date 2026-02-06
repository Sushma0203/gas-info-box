class EmergencyDao {
  int? id;
  String? code;
  String? nameNe;
  String? name;
  String? logo;
  bool? isMobileNoRequired;

  EmergencyDao(
      {this.id,
      this.code,
      this.nameNe,
      this.name,
      this.logo,
      this.isMobileNoRequired});

  EmergencyDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    nameNe = json['name_ne'];
    name = json['name'];
    logo = json['logo'];
    isMobileNoRequired = json['is_mobile_no_required'];
  }
}
