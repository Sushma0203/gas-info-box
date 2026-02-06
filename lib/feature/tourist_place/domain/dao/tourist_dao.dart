import 'dart:convert';

class TouristDao {
  int? id;
  String? code;
  Name? name;
  Name? address;
  List<FeeStructure>? feeStructure;
  List<OpeningDuration>? openingDuration;
  Name? importance;
  int? displayOrder;
  int? districtId;
  Name? description;
  List<String>? images;
  String? mapImage;
  String? coordinates;
  String? createdAt;
  String? updatedAt;
  bool? isActive;
  int? createdBy;
  int? updatedBy;
  int? deletedUqCode;
  String? deletedBy;
  int? palikaId;
  int? categoryId;
  String? nameNe;
  List<VideoDao>? videos;
  List<VideoDao>? imageList;

  TouristDao({
    this.id,
    this.code,
    this.name,
    this.address,
    this.feeStructure,
    this.openingDuration,
    this.importance,
    this.displayOrder,
    this.districtId,
    this.description,
    this.images,
    this.mapImage,
    this.coordinates,
    this.createdAt,
    this.updatedAt,
    this.isActive,
    this.createdBy,
    this.updatedBy,
    this.deletedUqCode,
    this.deletedBy,
    this.palikaId,
    this.categoryId,
    this.nameNe,
    this.videos,
  });

  TouristDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'] != null ? new Name.fromJson(json['name']) : null;
    address =
        json['address'] != null ? new Name.fromJson(json['address']) : null;
    if (json['fee_structure'] != null) {
      feeStructure = <FeeStructure>[];
      json['fee_structure'].forEach((v) {
        feeStructure!.add(new FeeStructure.fromJson(v));
      });
    }
    if (json['opening_duration'] != null) {
      openingDuration = <OpeningDuration>[];
      json['opening_duration'].forEach((v) {
        openingDuration!.add(new OpeningDuration.fromJson(v));
      });
    }
    importance = json['importance'] != null
        ? new Name.fromJson(json['importance'])
        : null;
    displayOrder = json['display_order'];
    districtId = json['district_id'];
    description = json['description'] != null &&
            json['description'] is String &&
            json['description'].startsWith('{')
        ? Name.fromJson(jsonDecode(json['description']))
        : json['description'] != null
            ? Name.fromJson({'np': json['description']})
            : null;

    if (json['image'] is String && json['image'].isNotEmpty) {
      images = [];
      images!.add(json['image'].toString());
    } else if (json['image'] is List && json['image'].isNotEmpty) {
      images = [];
      json['image'].forEach((ele) {
        if (ele is String && ele.isNotEmpty) {
          images!.add(ele.toString());
        }
      });
    }
    if (json['video_list'] != null) {
      videos = <VideoDao>[];
      json['video_list'].forEach((v) {
        videos!.add(VideoDao.fromJson(v));
      });
    }
    if (json['image_list'] != null) {
      imageList = <VideoDao>[];
      json['image_list'].forEach((v) {
        imageList!.add(VideoDao.fromJson(v));
      });
    }
    mapImage = json['map_image'];
    coordinates = json['coordinates'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isActive = json['is_active'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedUqCode = json['deleted_uq_code'];
    deletedBy = json['deleted_by'];
    palikaId = json['palika_id'];
    categoryId = json['category_id'];
    nameNe = json['name_ne'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    if (this.name != null) {
      data['name'] = this.name!.toJson();
    }
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    if (this.feeStructure != null) {
      data['fee_structure'] =
          this.feeStructure!.map((v) => v.toJson()).toList();
    }
    if (this.openingDuration != null) {
      data['opening_duration'] =
          this.openingDuration!.map((v) => v.toJson()).toList();
    }
    if (this.importance != null) {
      data['importance'] = this.importance!.toJson();
    }
    data['display_order'] = this.displayOrder;
    data['district_id'] = this.districtId;
    data['description'] = this.description;

    if (this.images != null) {
      data['image'] = this.images!.map((v) => v).toList();
    }

    data['map_image'] = this.mapImage;
    data['coordinates'] = this.coordinates;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['is_active'] = this.isActive;
    data['created_by'] = this.createdBy;
    data['updated_by'] = this.updatedBy;
    data['deleted_uq_code'] = this.deletedUqCode;
    data['deleted_by'] = this.deletedBy;
    data['palika_id'] = this.palikaId;
    data['category_id'] = this.categoryId;
    data['name_ne'] = this.nameNe;
    return data;
  }
}

class Name {
  String? np;

  Name({this.np});

  Name.fromJson(Map<String, dynamic> json) {
    np = json['np'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['np'] = this.np;
    return data;
  }
}

class FeeStructure {
  String? feeCategoryId;
  String? amount;

  FeeStructure({this.feeCategoryId, this.amount});

  FeeStructure.fromJson(Map<String, dynamic> json) {
    feeCategoryId = json['fee_category_id'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fee_category_id'] = this.feeCategoryId;
    data['amount'] = this.amount;
    return data;
  }
}

class OpeningDuration {
  String? day;
  String? timeFrom;
  String? timeTo;

  OpeningDuration({this.day, this.timeFrom, this.timeTo});

  OpeningDuration.fromJson(Map<String, dynamic> json) {
    day = json['day'];
    timeFrom = json['time_from'];
    timeTo = json['time_to'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['day'] = this.day;
    data['time_from'] = this.timeFrom;
    data['time_to'] = this.timeTo;
    return data;
  }
}

class VideoDao {
  int? id;
  String? title;
  String? videoUrl;
  String? imageUrl;

  VideoDao({this.id, this.title, this.videoUrl});

  VideoDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    videoUrl = json['video_url'];

    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['video_url'] = this.videoUrl;
    return data;
  }
}
