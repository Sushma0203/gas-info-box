class ScanModel {
  final int id;
  final String fileNumber;
  final String nameEn;
  final String nameNp;
  final String citizenshipNumber;
  final String scannedDateBs;

  ScanModel({
    required this.id,
    required this.fileNumber,
    required this.nameNp,
    required this.nameEn,
    required this.citizenshipNumber,
    required this.scannedDateBs,
  });

  factory ScanModel.fromJson(Map<String, dynamic> json) {
    return ScanModel(
      id: json['id'],
      fileNumber: json['file_number'] ?? '',
      nameNp: json['name_lc'] ?? '',
      nameEn: json['name_en'] ?? '',
      citizenshipNumber: json['owner_citizenship_number'] ?? '',
      scannedDateBs: json['scanned_date_bs'] ?? '',
    );
  }
}
