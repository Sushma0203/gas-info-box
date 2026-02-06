class VDCMunicipalities {
  String? provinceName;
  String? provinceNameN;
  bool? isSifarish;
  bool? isEservice;
  String? districtName;
  String? districtNameN;
  int? localBodyId;
  String? localBodyName;
  String? localBodyNameN;
  String? localBodyUrl;
  String? apiBaseUrl;
  int? taxpayerClientId;
  int? status;
  String? totalPopulation;
  String? totalArea;
  int? totalWards;
  dynamic sifarisClientId;

  VDCMunicipalities(
      {this.provinceName,
        this.provinceNameN,
        this.isSifarish,
        this.isEservice,
        this.districtName,
        this.districtNameN,
        this.localBodyId,
        this.localBodyName,
        this.localBodyNameN,
        this.localBodyUrl,
        this.apiBaseUrl,
        this.taxpayerClientId,
        this.status,
        this.totalPopulation,
        this.totalArea,
        this.totalWards,
        this.sifarisClientId});

  VDCMunicipalities.fromJson(Map<String, dynamic> json) {
    provinceName = json['provinceName'];
    provinceNameN = json['provinceNameN'];
    isSifarish = json['is_sifarish'];
    isEservice = json['is_eservice'];
    districtName = json['districtName'];
    districtNameN = json['districtNameN'];
    localBodyId = json['localBodyId'];
    localBodyName = json['localBodyName'];
    localBodyNameN = json['localBodyNameN'];
    localBodyUrl = json['localBodyUrl'];
    apiBaseUrl = json['apiBaseUrl'];
    taxpayerClientId = json['taxpayerClientId'];
    status = json['status'];
    totalPopulation = json['totalPopulation'];
    totalArea = json['totalArea'];
    totalWards = json['totalWards'];
    sifarisClientId = json['sifarisClientId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['provinceName'] = this.provinceName;
    data['provinceNameN'] = this.provinceNameN;
    data['is_sifarish'] = this.isSifarish;
    data['is_eservice'] = this.isEservice;
    data['districtName'] = this.districtName;
    data['districtNameN'] = this.districtNameN;
    data['localBodyId'] = this.localBodyId;
    data['localBodyName'] = this.localBodyName;
    data['localBodyNameN'] = this.localBodyNameN;
    data['localBodyUrl'] = this.localBodyUrl;
    data['apiBaseUrl'] = this.apiBaseUrl;
    data['taxpayerClientId'] = this.taxpayerClientId;
    data['status'] = this.status;
    data['totalPopulation'] = this.totalPopulation;
    data['totalArea'] = this.totalArea;
    data['totalWards'] = this.totalWards;
    data['sifarisClientId'] = this.sifarisClientId;
    return data;
  }
}