class DoItImportantPlace {
  String? title;
  String? category;
  String? latitude;
  String? longitude;
  String? nid;

  DoItImportantPlace(
      {this.title, this.category, this.latitude, this.longitude, this.nid});

  DoItImportantPlace.fromJson(Map<String, dynamic> json) {
    title = json['Title'];
    category = json['Category'];
    latitude = json['Latitude'];
    longitude = json['Longitude'];
    nid = json['Nid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Title'] = this.title;
    data['Category'] = this.category;
    data['Latitude'] = this.latitude;
    data['Longitude'] = this.longitude;
    data['Nid'] = this.nid;
    return data;
  }
}
