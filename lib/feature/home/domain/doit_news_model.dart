class NewsModel {
  String? title;
  String? tags;
  String? body;
  String? image;
  String? supportingDocuments;

  NewsModel(
      {this.title, this.tags, this.body, this.image, this.supportingDocuments});

  NewsModel.fromJson(Map<String, dynamic> json) {
    title = json['Title'];
    tags = json['Tags'];
    body = json['Body'];
    image = json['Image'];
    supportingDocuments = json['Supporting Documents'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Title'] = this.title;
    data['Tags'] = this.tags;
    data['Body'] = this.body;
    data['Image'] = this.image;
    data['Supporting Documents'] = this.supportingDocuments;
    return data;
  }
}
