class ChatSearchItemModel {
  int? id;
  String? name;
  String? mobileNo;
  String? imagePath;

  ChatSearchItemModel({this.id, this.name, this.mobileNo, this.imagePath});

  ChatSearchItemModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobileNo = json['mobile_no'];
    imagePath = json['image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['mobile_no'] = this.mobileNo;
    data['image_path'] = this.imagePath;
    return data;
  }
}
