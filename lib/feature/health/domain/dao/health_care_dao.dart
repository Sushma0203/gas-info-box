class HealthCareDao {
  int? id;
  String? nameEn;
  String? nameNe;
  String? logo;
  String? headnameEn;
  String? headnameNe;

  HealthCareDao({this.id, this.nameEn, this.nameNe, this.headnameEn, this.headnameNe});

  HealthCareDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameEn = json['name_en'];
    nameNe = json['name_ne'];
    logo = json['logo'] ?? json['image_path'];
    headnameEn = json['head_name_en'];
    headnameNe = json['head_name_ne'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title_en'] = this.nameEn;
    data['title_np'] = this.nameNe;
    data['logo'] = this.logo;
    return data;
  }
}
