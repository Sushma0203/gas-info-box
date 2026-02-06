

class YojanaDetailModel {
  final int? id;
  final String? yojanaName;
  final String? yojanaCode;
  final String? yojanaType;
  final String? wardNo;
  final String? fiscalYear;
  final String? budget;
  final String? startDate;
  final String? endDate;
  final String? yojanaDescription;
  final List<String>? photos;
  final List<String>? oldPhotos;
  final String? remarks;
  final String? createdAt;

  YojanaDetailModel({
    this.id,
    this.yojanaName,
    this.yojanaCode,
    this.yojanaType,
    this.wardNo,
    this.fiscalYear,
    this.budget,
    this.startDate,
    this.endDate,
    this.yojanaDescription,
    this.photos,
    this.oldPhotos,
    this.remarks,
    this.createdAt,
  });

  factory YojanaDetailModel.fromJson(Map<String, dynamic> json) {
    return YojanaDetailModel(
      
      id: json['id'],
      yojanaName: json['yojana_name'],
      yojanaCode: json['yojana_code'],
      yojanaType: json['yojana_type'],
      wardNo: json['ward_no'],
      fiscalYear: json['fiscal_year'],
      budget: json['budget'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      yojanaDescription: json['yojana_description'],
      photos: (json['photos'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      oldPhotos: (json['old_photos'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      remarks: json['remarks'],
      createdAt: json['created_at'],
    );
  }
}

