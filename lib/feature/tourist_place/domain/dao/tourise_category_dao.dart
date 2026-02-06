class TouriseCategoryDao {
  int? id;
  String? nameNe;
  String? code;

  String? logo;

  TouriseCategoryDao({
    this.id,
    this.nameNe,
    this.code,
    this.logo,
  });

  TouriseCategoryDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameNe = json['name_ne'];
    code = json['code'];
    logo = json['logo'] ?? json['logo_path'];
  }

  toJson() {
    return {
      'id': id,
      'title_en': nameNe,
      'title_np': nameNe,
      'code': code,
      "asset": logo
    };
  }
}
