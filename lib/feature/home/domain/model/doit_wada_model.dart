class WardModel {
  String? language;
  String? title;
  String? wardContactNumber;
  String? population;
  String? body;
  String? image;
  String? supportingDocuments;
  String? nid;
  String? email;
  String? designation;
  String? wardNo;
  String? wardMemberContact;

  WardModel(
      {this.language,
      this.title,
      this.designation,
      this.wardContactNumber,
      this.email,
      this.population,
      this.body,
      this.image,
      this.wardNo,
      this.supportingDocuments,
      this.wardMemberContact,
      this.nid});

  WardModel.fromJson(Map<String, dynamic> json) {
    language = json['Language'];
    title = json['Title'];
    wardContactNumber = json['Ward Contact Number'];
    population = json['Population'];
    designation = json['Designation'];
    // wardContactNumber = json['Phone Number'];
    email = json['Email'];
    wardNo = json['Ward'];
    body = json['Body'];
    image = json['Image'];
    supportingDocuments = json['Supporting Documents'];
    nid = json['Nid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Language'] = this.language;
    data['Title'] = this.title;
    data['Ward Contact Number'] = this.wardContactNumber;
    data['Population'] = this.population;
    data['Body'] = this.body;
    data['Image'] = this.image;
    data['Supporting Documents'] = this.supportingDocuments;
    data['Nid'] = this.nid;
    return data;
  }
}
