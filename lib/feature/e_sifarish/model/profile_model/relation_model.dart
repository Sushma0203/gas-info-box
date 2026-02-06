class RelationListModel {
  int? id;
  int? clientId;
  String? code;
  String? nameEn;
  String? nameNp;
  // Null? allowMultiple;
  // Null? description;
  bool? status;
  int? createdBy;
  String? createdOn;
  int? updatedBy;
  String? updatedOn;
  // Null? deletedBy;
  // Null? deletedOn;
  bool? isDeleted;
  int? deletedUqCode;
  // Null? displayOrder;
  // Null? clientWard;

  RelationListModel({
    this.id,
    this.clientId,
    this.code,
    this.nameEn,
    this.nameNp,
    // this.allowMultiple,
    // this.description,
    this.status,
    this.createdBy,
    this.createdOn,
    this.updatedBy,
    this.updatedOn,
    // this.deletedBy,
    // this.deletedOn,
    this.isDeleted,
    this.deletedUqCode,
    // this.displayOrder,
    // this.clientWard,
  });

  RelationListModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    clientId = json['client_id'];
    code = json['code'];
    nameEn = json['name_en'];
    nameNp = json['name_np'];
    // allowMultiple = json['allow_multiple'];
    // description = json['description'];
    status = json['status'];
    createdBy = json['created_by'];
    createdOn = json['created_on'];
    updatedBy = json['updated_by'];
    updatedOn = json['updated_on'];
    // deletedBy = json['deleted_by'];
    // deletedOn = json['deleted_on'];
    isDeleted = json['is_deleted'];
    deletedUqCode = json['deleted_uq_code'];
    // displayOrder = json['display_order'];
    // clientWard = json['client_ward'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['client_id'] = this.clientId;
    data['code'] = this.code;
    data['name_en'] = this.nameEn;
    data['name_np'] = this.nameNp;
    // data['allow_multiple'] = this.allowMultiple;
    // data['description'] = this.description;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['created_on'] = this.createdOn;
    data['updated_by'] = this.updatedBy;
    data['updated_on'] = this.updatedOn;
    // data['deleted_by'] = this.deletedBy;
    // data['deleted_on'] = this.deletedOn;
    data['is_deleted'] = this.isDeleted;
    data['deleted_uq_code'] = this.deletedUqCode;
    // data['display_order'] = this.displayOrder;
    // data['client_ward'] = this.clientWard;
    return data;
  }
}
