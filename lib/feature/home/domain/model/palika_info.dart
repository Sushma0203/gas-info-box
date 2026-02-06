class PalikaInfo {
  int? id;
  String? name;
  String? nameNe;
  String? description;
  String? descriptionNe;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  int? wardCount;
  String? phone;
  String? mobile;
  String? email;
  String? website;
  String? address;
  String? addressNe;
  String? leftLogo;
  String? rightLogo;
  String? clientUrl;
  Slogan? slogan;
  String? tollFreeNo;
  String? orgStructure;

  PalikaInfo(
      {this.id,
      this.name,
      this.nameNe,
      this.description,
      this.descriptionNe,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.wardCount,
      this.phone,
      this.mobile,
      this.email,
      this.website,
      this.address,
      this.addressNe,
      this.leftLogo,
      this.rightLogo,
      this.clientUrl,
      this.slogan,
      this.tollFreeNo,
      this.orgStructure});

  PalikaInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
    description = json['description'];
    descriptionNe = json['description_ne'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    wardCount = json['ward_count'];
    phone = json['phone'];
    mobile = json['mobile'];
    email = json['email'];
    website = json['website'];
    address = json['address'];
    addressNe = json['address_ne'];
    leftLogo = json['left_logo'];
    rightLogo = json['right_logo'];
    clientUrl = json['client_url'];
    slogan =
        json['slogan'] != null ? new Slogan.fromJson(json['slogan']) : null;
    tollFreeNo = json['toll_free_no'];
    orgStructure = json['org_structure'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    data['description'] = this.description;
    data['description_ne'] = this.descriptionNe;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['ward_count'] = this.wardCount;
    data['phone'] = this.phone;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['website'] = this.website;
    data['address'] = this.address;
    data['address_ne'] = this.addressNe;
    data['left_logo'] = this.leftLogo;
    data['right_logo'] = this.rightLogo;
    data['client_url'] = this.clientUrl;
    if (this.slogan != String) {
      data['slogan'] = this.slogan!.toJson();
    }
    data['toll_free_no'] = this.tollFreeNo;
    data['org_structure'] = this.orgStructure;
    return data;
  }
}

class Slogan {
  String? np;
  String? en;

  Slogan({this.np, this.en});

  Slogan.fromJson(Map<String, dynamic> json) {
    np = json['np'];
    en = json['en'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['np'] = this.np;
    data['en'] = this.en;
    return data;
  }
}
