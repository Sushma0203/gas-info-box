class District {
  String? districtName;
  String? districtNameN;
  int? districtId;

  District({this.districtName, this.districtNameN, this.districtId});

  District.fromJson(Map<String, dynamic> json) {
    districtName = json['districtName'];
    districtNameN = json['districtNameN'];
    districtId = json['districtId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['districtName'] = this.districtName;
    data['districtNameN'] = this.districtNameN;
    data['districtId'] = this.districtId;
    return data;
  }
}