class UserModel {
  int? id;
  String? username;
  String? name;
  String? mobile;

  UserModel({this.id, this.username, this.name, this.mobile});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    name = json['name'];
    mobile = json['mobile'];
  }
}
