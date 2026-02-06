class GunasoDao {
  int? id;
  String? title;
  String? address;
  String? mobileNo;
  String? email;
  String? status;
  String? createdAt;

  GunasoDao(
      {this.id,
      this.title,
      this.address,
      this.mobileNo,
      this.email,
      this.createdAt,
      this.status});

  GunasoDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    address = json['address'];
    mobileNo = json['mobile_no'];
    email = json['email'];
    status = json['status'];
    createdAt = json['created_at'];
  }
}
