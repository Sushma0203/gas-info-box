// class YojanaModel {
//   final int id;
//   final String yojanaName;
//   final String yojanaType;
//   final String wardNo;
//   final String budget;
//   final String startDate;
//   final String endDate;
// // final double progress;

//   YojanaModel({
//     required this.id,
//     required this.yojanaName,
//     required this.yojanaType,
//     required this.wardNo,
//     required this.budget,
//     required this.startDate,
//     required this.endDate,
//   });

//   factory YojanaModel.fromJson(Map<String, dynamic> json) {
//     return YojanaModel(
//       id: json['id'],
//       yojanaName: json['yojana_name'],
//       yojanaType: json['yojana_type'] ?? '',
//       wardNo: json['ward_no'] ?? '',
//       budget: json['budget'] ?? '',
//       startDate: json['start_date'] ?? '',
//       endDate: json['end_date'] ?? '',
// // progress: double.parse(json['progress_percent'].toString()),
//     );
//   }
// }

class YojanaTypeModel {
  final int? id;
  final String? nameEn;
  final String? nameNe;

  YojanaTypeModel({
    this.id,
    this.nameEn,
    this.nameNe,
  });

  factory YojanaTypeModel.fromJson(Map<String, dynamic> json) {
    return YojanaTypeModel(
      id: json['id'],
      nameEn: json['name_en'],
      nameNe: json['name_ne'],
    );
  }
}

class FiscalYearModel {
  final int? id;
  final String? code;

  FiscalYearModel({
    this.id,
    this.code,
  });

  factory FiscalYearModel.fromJson(Map<String, dynamic> json) {
    return FiscalYearModel(
      id: json['id'],
      code: json['code'],
    );
  }
}


class YojanaModel {
  final int? id;
  final String? yojanaName;
  final String? yojanaCode;
  final YojanaTypeModel? yojanaType;
  final String? wardNo;
  final FiscalYearModel? fiscalYear;
  final String? budget;
  final String? startDate;
  final String? endDate;
  final String? yojanaDescription;
  final List<String>? photos;
  final List<String>? oldPhotos;
  final String? remarks;
  final String? createdAt;
  final int? progressPercent;

  YojanaModel({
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
    this.progressPercent,
  });

  factory YojanaModel.fromJson(Map<String, dynamic> json) {
    List<String> _parsePhotos(dynamic value) {
      if (value == null) return [];
      if (value is List) {
        return value
            .where((e) => e != null && e.toString().isNotEmpty)
            .map((e) => e.toString())
            .toList();
      }
      return [];
    }

    return YojanaModel(
      id: json['id'],
      yojanaName: json['yojana_name'],
      yojanaCode: json['yojana_code'],
       yojanaType: json['yojana_type'] != null
          ? YojanaTypeModel.fromJson(json['yojana_type'])
          : null,
      wardNo: json['ward_no']?.toString(),
      fiscalYear: json['fiscal_year'] != null
          ? FiscalYearModel.fromJson(json['fiscal_year'])
          : null,
      budget: json['budget'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      yojanaDescription: json['yojana_description'],
      photos: _parsePhotos(json['photos']),
      oldPhotos: _parsePhotos(json['old_photos']),
      remarks: json['remarks'],
      createdAt: json['created_at'],
      progressPercent: json['progress_percent'] ?? 0,
    );
  }
}
