class SuggestionProgressDao {
  int? id;
  int? status;
  String? remarks;
  int? suggestionId;
  String? filePath;
  SuggestionStatus? suggestionStatus;

  SuggestionProgressDao(
      {this.id,
      this.status,
      this.remarks,
      this.suggestionId,
      this.filePath,
      this.suggestionStatus});

  SuggestionProgressDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    remarks = json['remarks'];
    suggestionId = json['suggestion_id'];
    filePath = json['file_path'];
    suggestionStatus = json['suggestion_status'] != null
        ? new SuggestionStatus.fromJson(json['suggestion_status'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    data['suggestion_id'] = this.suggestionId;
    data['file_path'] = this.filePath;
    if (this.suggestionStatus != null) {
      data['suggestion_status'] = this.suggestionStatus!.toJson();
    }
    return data;
  }
}

class SuggestionStatus {
  int? id;
  String? name;
  String? nameNe;

  SuggestionStatus({this.id, this.name, this.nameNe});

  SuggestionStatus.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameNe = json['name_ne'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_ne'] = this.nameNe;
    return data;
  }
}


