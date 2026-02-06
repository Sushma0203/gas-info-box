class States {
  String? provinceName;
  String? provinceNameN;
  int? provinceId;

  States({this.provinceName, this.provinceNameN, this.provinceId});

  States.fromJson(Map<String, dynamic> json) {
    provinceName = json['name_en'];
    provinceNameN = json['name_np'];
    provinceId = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['provinceName'] = this.provinceName;
    data['provinceNameN'] = this.provinceNameN;
    data['provinceId'] = this.provinceId;
    return data;
  }
}
