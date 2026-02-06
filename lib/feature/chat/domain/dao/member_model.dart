class ChatMemberModel {
  int? id;
  String? nameEng;
  String? nameNep;
  String? photo;
  String? photoLinkForCommittee;
  dynamic district;

  ChatMemberModel({
    this.id,
    this.nameEng,
    this.nameNep,
    this.photo,
    this.photoLinkForCommittee,
    this.district,
  });
  ChatMemberModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nameEng = json['name_eng'];
    nameNep = json['name_nep'];
    photo = json['photo'];
    photoLinkForCommittee = json['photo_link_for_committee'];
    district = json['district'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_eng': nameEng,
      'name_nep': nameNep,
      'photo': photo,
      'photo_link_for_committee': photoLinkForCommittee,
      'district': district,
    };
  }

  @override
  bool operator ==(Object other) => other is ChatMemberModel && other.id == id;
}
