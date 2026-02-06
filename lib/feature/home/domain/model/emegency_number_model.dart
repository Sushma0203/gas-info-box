class EmergencyNum {
  String? title;
  String? address;
  String? phoneNumber;
  String? phone;

  EmergencyNum({this.title, this.address, this.phoneNumber});

  EmergencyNum.fromJson(Map<String, dynamic> json) {
    title = json['Title'];
    address = json['Address'];
    phoneNumber = json['Phone Number'];
    phone = json["फोन"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Title'] = this.title;
    data['Address'] = this.address;
    data['Phone Number'] = this.phoneNumber;
    data['फोन'] = this.phone;
    return data;
  }
}
