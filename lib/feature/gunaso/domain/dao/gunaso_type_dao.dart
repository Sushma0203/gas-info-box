class GunasoTypeDao {
  int? id;
  String? nameEn;
  String? nameNP;

  GunasoTypeDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameEn = json['name'];
    nameEn = json['name_ne'];
  }
}
