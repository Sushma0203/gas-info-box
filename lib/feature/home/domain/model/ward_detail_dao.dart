class WardDetailDao {
  int? id;
  int? wardNo;
  String? slogan;
  String? phoneNo;
  String? email;
  String? website;
  String? fax;
  String? description;
  String? addressNp;
  String? addressEn;
  bool? status;
  int? wardHeadId;
  String? image;
  WardHead? wardHead;
  List<String>? imageList;
  List<String>? videoList;

  WardDetailDao({
    this.id,
    this.wardNo,
    this.slogan,
    this.phoneNo,
    this.email,
    this.website,
    this.fax,
    this.description,
    this.addressNp,
    this.addressEn,
    this.status,
    this.wardHeadId,
    this.image,
    this.wardHead,
    this.imageList,
    this.videoList,
  });

  WardDetailDao.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    wardNo = json['ward_no'] ?? 0;
    slogan = json['slogan'];
    phoneNo = json['phone_no'];
    email = json['email'];
    website = json['website'];
    fax = json['fax'] ?? 'N/A';
    description = json['description'];
    addressNp = json['address_np'];
    addressEn = json['address_en'];
    status = json['status'] ?? false;
    wardHeadId = json['ward_head_id'] ?? 0;
    image = json['image'];
    if (json['image_list'] is List && json['image_list'].isNotEmpty) {
      imageList = [];
      json['image_list'].forEach((ele) {
        imageList!.add(ele);
      });
    }
    if (json['video_list'] is List && json['video_list'].isNotEmpty) {
      videoList = [];
      json['video_list'].forEach((ele) {
        videoList!.add(ele);
      });
    }

    wardHead =
        json['ward_head'] != null ? WardHead.fromJson(json['ward_head']) : null;
  }
}

class WardHead {
  int? id;
  String? name;
  String? nameNe;
  String? mobile;
  String? email;
  int? hrDesignationId;
  String? photoUploadPath;
  Designation? designation;

  WardHead(
      {this.id,
      this.name,
      this.nameNe,
      this.mobile,
      this.email,
      this.hrDesignationId,
      this.photoUploadPath,
      this.designation});

  WardHead.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? 'Default Name';
    nameNe = json['name_ne'] ?? 'Default Name (NE)';
    mobile = json['mobile'] ?? 'N/A';
    email = json['email'] ?? 'example@example.com';
    hrDesignationId = json['hr_designation_id'] ?? 0;
    photoUploadPath = json['photo_upload_path'] ?? 'default_photo.png';
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['hr_designation_id'] = this.hrDesignationId;
    data['photo_upload_path'] = this.photoUploadPath;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    return data;
  }
}

class Designation {
  int? id;
  String? name;
  String? nameNe;

  Designation({this.id, this.name, this.nameNe});

  Designation.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? 'Default Designation';
    nameNe = json['name_ne'] ?? 'Default Designation (NE)';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    return data;
  }
}
