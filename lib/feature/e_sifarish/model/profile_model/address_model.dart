class AddressModel {
  int? id;
  String? nameEn;
  String? nameNp;
  String? code;

  AddressModel({this.id, this.nameEn, this.nameNp, this.code});

  AddressModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    nameEn = json['name_en'];
    nameNp = json['name_np'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name_en'] = this.nameEn;
    data['name_np'] = this.nameNp;
    return data;
  }
}
