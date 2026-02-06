class EducationalModel {
  final int id;
  final String? name;
  final String? nameNe;
  final String? headName;
  final String? headNameNe;
  final String? introduction;
  final String? email;
  final String? website;
  final String? mobile;
  final String? phone;
  final String? address;
  final String? lat;
  final String? lng;
  final String? imagePath;
  final bool isActive;

  EducationalModel({
    required this.id,
    this.name,
    this.nameNe,
    this.headName,
    this.headNameNe,
    this.introduction,
    this.email,
    this.website,
    this.mobile,
    this.phone,
    this.address,
    this.lat,
    this.lng,
    this.imagePath,
    required this.isActive,
  });

  factory EducationalModel.fromJson(Map<String, dynamic> json) {
    return EducationalModel(
      id: json['id'],
      name: json['name'],
      nameNe: json['name_ne'],
      headName: json['head_name'],
      headNameNe: json['head_name_ne'],
      introduction: json['introduction'],
      email: json['email'],
      website: json['website'],
      mobile: json['mobile'],
      phone: json['phone'],
      address: json['address'],
      lat: json['lat'],
      lng: json['lng'],
      imagePath: json['image_path'],
      isActive: json['is_active'] ?? false,
    );
  }
}
