class EducationModel {
  int? id;
  String? title;
  String? description;
  String? imageUrl;

  EducationModel({
    this.id,
    this.title,
    this.description,
    this.imageUrl,
  });

  EducationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] as int?;
    title = json['title'] as String?;
    description = json['description'] as String?;
    imageUrl = json['image_url'] as String?;
  }
}
