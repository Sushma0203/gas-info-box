class PaymentTypeModel {
  String? name;
  String? code;
  String? imageUrl;

  PaymentTypeModel({this.name, this.code, this.imageUrl});

  PaymentTypeModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    code = json['code'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['code'] = this.code;
    data['image_url'] = this.imageUrl;
    return data;
  }
}
