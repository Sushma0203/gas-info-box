class SifarisTypeModel {
  int? id;
  String? code;
  String? nameEn;
  String? nameNp;
  dynamic parentId;
  String? createdAt;
  String? updatedAt;

  SifarisTypeModel(
      {this.id,
      this.code,
      this.nameEn,
      this.nameNp,
      this.parentId,
      this.createdAt,
      this.updatedAt});

  SifarisTypeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    nameEn = json['name_en'];
    nameNp = json['name_np'];
    parentId = json['parent_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name_en'] = this.nameEn;
    data['name_np'] = this.nameNp;
    data['parent_id'] = this.parentId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
