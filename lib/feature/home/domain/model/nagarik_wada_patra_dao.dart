class NagarikWadaCategoryDao {
  int? id;
  String? code;
  String? nameNp;
  String? nameEn;
  String? logoPath;
  bool? status;

  NagarikWadaCategoryDao(
      {this.id,
      this.code,
      this.nameNp,
      this.nameEn,
      this.logoPath,
      this.status});

  NagarikWadaCategoryDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    nameNp = json['name_np'];
    nameEn = json['name_en'];
    logoPath = json['logo_path'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name_np'] = this.nameNp;
    data['name_en'] = this.nameEn;
    data['logo_path'] = this.logoPath;
    data['status'] = this.status;
    return data;
  }
}
