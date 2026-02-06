class ScanDetailModel {
  final ScanInfo scanInfo;
  // final List<ScanLog> scanLogs;

  ScanDetailModel({
    required this.scanInfo,
    // required this.scanLogs,
  });

  factory ScanDetailModel.fromJson(Map<String, dynamic> json) {
    return ScanDetailModel(
      scanInfo: ScanInfo.fromJson(json['scan_info']),
      // scanLogs: (json['scan_logs'] as List)
      //     .map((e) => ScanLog.fromJson(e))
      //     .toList(),
    );
  }
}

class ScanInfo {
  final int id;
  final String fileNumber;
  final String nameNp;
  final String citizenshipNo;
  final String scannedDateBs;
  final String landKittaNumber;
  final List<ScanFile> files;

  ScanInfo({
    required this.id,
    required this.fileNumber,
    required this.nameNp,
    required this.citizenshipNo,
    required this.scannedDateBs,
    required this.landKittaNumber,
    required this.files,
  });

  factory ScanInfo.fromJson(Map<String, dynamic> json) {
    return ScanInfo(
      id: json['id'],
      fileNumber: json['file_number'] ?? '',
      nameNp: json['name_lc'] ?? '',
      citizenshipNo: json['owner_citizenship_number'] ?? '',
      scannedDateBs: json['scanned_date_bs'] ?? '',
      landKittaNumber: json['land_kitta_number'] ?? '',
      files: (json['scan_files'] as List)
          .map((e) => ScanFile.fromJson(e))
          .toList(),
    );
  }
}

class ScanFile {
  final int id;
  final String file;

  ScanFile({
    required this.id,
    required this.file,
  });

  factory ScanFile.fromJson(Map<String, dynamic> json) {
    return ScanFile(
      id: json['id'],
      file: json['file'],
    );
  }
}
