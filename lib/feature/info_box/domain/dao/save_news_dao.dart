import 'dart:io';

class SaveNewsDao {
  final String? titleNe;
  final String? title;

  final String? descriptionNe;
  final String? description;

  final File? image;
  final File? video;
  final int? wardNo;
  final int? branchId;

  SaveNewsDao({
    this.titleNe,
    this.description,
    this.descriptionNe,
    this.title,
    this.image,
    this.video,
    this.wardNo,
    this.branchId,
  });

  Map<String, dynamic> toJson() {
    return {
      'title_ne': titleNe,
      'title': titleNe,
      'descriptionNe': descriptionNe,
      'description': description,
      'image': image,
      'video': video,
      'wardNo': wardNo,
      'branchId': branchId,
    };
  }
}
