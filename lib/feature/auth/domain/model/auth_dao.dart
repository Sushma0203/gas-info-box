class LoginDao {
  String? token;
  String? name;
  String? role;
  String? gunasoRole;

  Info? info;
  int? id;

  LoginDao({this.token, this.name, this.role, this.info});

  LoginDao.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    name = json['name'];
    id = json['id'];
    role = json['role'];
    gunasoRole = json['gunaso_role'];
    info = json['info'] != null && json['info'] is Map
        ? Info.fromJson(json['info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    data['name'] = this.name;
    data['role'] = this.role;
    if (this.info != null) {
      data['info'] = this.info!.toJson();
    }
    return data;
  }
}

class Info {
  String? name;
  String? email;
  Branch? branch;
  Null? wardNo;
  Branch? employee;
  Branch? representative;
  String? mobileNo;

  Info(
      {this.name,
      this.email,
      this.branch,
      this.wardNo,
      this.employee,
      this.representative,
      this.mobileNo});

  Info.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    branch =
        json['branch'] != null ? new Branch.fromJson(json['branch']) : null;
    wardNo = json['ward_no'];
    employee =
        json['employee'] != null ? new Branch.fromJson(json['employee']) : null;
    representative = json['representative'] != null
        ? new Branch.fromJson(json['representative'])
        : null;
    mobileNo = json['mobile_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    if (this.branch != null) {
      data['branch'] = this.branch!.toJson();
    }
    data['ward_no'] = this.wardNo;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.representative != null) {
      data['representative'] = this.representative!.toJson();
    }
    data['mobile_no'] = this.mobileNo;
    return data;
  }
}

class Branch {
  Null? id;
  Null? np;
  Null? en;

  Branch({this.id, this.np, this.en});

  Branch.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    np = json['np'];
    en = json['en'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['np'] = this.np;
    data['en'] = this.en;
    return data;
  }
}
