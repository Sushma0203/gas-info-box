import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';

class ArticleDao {
  int? id;
  String? title;
  String? titleNe;
  int? wardNo;
  dynamic branchId;
  String? description;
  String? image;
  String? video;

  String? createdAt;
  List<VideoDao>? videoList;
  List<VideoDao>? imageList;
  int? categoryId;
  String? categoryName;
  Category? category;

  ArticleDao({
    this.id,
    this.title,
    this.titleNe,
    this.wardNo,
    this.branchId,
    this.description,
    this.image,
    this.createdAt,
    this.imageList,
    this.video,
    this.videoList,
  });

  ArticleDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    titleNe = json['title_ne'];
    wardNo = json['ward_no'];
    branchId = json['branch_id'];
    description = json['description'];
    image = json['image'];
    createdAt = json['created_at'];
    video = json['video'];
    imageList = json['image_list'] != null
        ? (json['image_list'] as List).map((i) => VideoDao.fromJson(i)).toList()
        : null;

    videoList = json['video_list'] != null
        ? (json['video_list'] as List).map((i) => VideoDao.fromJson(i)).toList()
        : null;

    categoryId = json['category_id'];
    categoryName = json['category_name'];
    category =
        json['category'] != null ? Category.fromJson(json['category']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['title'] = this.title;
    data['title_ne'] = this.titleNe;
    data['ward_no'] = this.wardNo;
    data['branch_id'] = this.branchId;
    data['description'] = this.description;
    data['image'] = this.image;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    if (this.category != null) {
      data['category'] = this.category!.toJson();
    }
    return data;
  }
}

class Category {
  int? id;
  Name? name;

  Category({this.id, this.name});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'] != null ? new Name.fromJson(json['name']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.name != null) {
      data['name'] = this.name!.toJson();
    }
    return data;
  }
}

class Name {
  String? np;
  String? en; // 👈 NEW

  Name({this.np, this.en});

  Name.fromJson(Map<String, dynamic> json) {
    np = json['np'];
    en = json['en']; // 👈 parse English
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['np'] = np;
    data['en'] = en; // 👈 send English
    return data;
  }
}
