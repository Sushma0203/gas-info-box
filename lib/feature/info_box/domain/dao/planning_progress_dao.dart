class PlanningProgressDao {
  int? id;
  int? status;
  String? remarks;
  int? planningId;
  String? filePath;
  PlanningStatus? suggestionStatus;

  PlanningProgressDao(
      {this.id,
      this.status,
      this.remarks,
      this.planningId,
      this.filePath,
      this.suggestionStatus});

  PlanningProgressDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    remarks = json['remarks'];
    planningId = json['suggestion_id'];
    filePath = json['file_path'];
    suggestionStatus = json['planning_status'] != null
        ? new PlanningStatus.fromJson(json['planning_status'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    data['suggestion_id'] = this.planningId;
    data['file_path'] = this.filePath;
    if (this.suggestionStatus != null) {
      data['planning_status'] = this.suggestionStatus!.toJson();
    }
    return data;
  }
}

class PlanningStatus {
  int? id;
  String? name;
  String? nameNe;

  PlanningStatus({this.id, this.name, this.nameNe});

  PlanningStatus.fromJson(Map<String, dynamic> json) {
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

class AlertResponseDao {
  int? id;
  String? status;
  String? remarks;
  int? alertId;
  String? filePath;

  AlertResponseDao({
    this.id,
    this.status,
    this.remarks,
    this.alertId,
    this.filePath,
  });

  AlertResponseDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    remarks = json['remarks'];
    alertId = json['alert_id'];
    filePath = json['file_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    data['alert_id'] = this.alertId;
    data['file_path'] = this.filePath;
    return data;
  }
}
