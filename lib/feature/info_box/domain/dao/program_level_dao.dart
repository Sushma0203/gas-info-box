class ProgramLevelDao {
  int? id;
  String? code;
  String? nameNe;
  String? nameEn;

  ProgramLevelDao({this.id, this.code, this.nameNe, this.nameEn});

  ProgramLevelDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    nameNe = json['name_ne'];
    nameEn = json['name_en'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name_ne'] = this.nameNe;
    data['name_en'] = this.nameEn;
    return data;
  }
}
