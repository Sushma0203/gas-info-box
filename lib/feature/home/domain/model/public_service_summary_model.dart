class PublicServiceSummaryModel {
  String? titleNe;
  String? title;
  int? count;
  String? descriptionNe;
  String? description;

  PublicServiceSummaryModel(
      {this.titleNe,
      this.title,
      this.count,
      this.descriptionNe,
      this.description});

  PublicServiceSummaryModel.fromJson(Map<String, dynamic> json) {
    titleNe = json['title_ne'];
    title = json['title'];
    count = json['count'];
    descriptionNe = json['description_ne'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title_ne'] = this.titleNe;
    data['title'] = this.title;
    data['count'] = this.count;
    data['description_ne'] = this.descriptionNe;
    data['description'] = this.description;
    return data;
  }
}
