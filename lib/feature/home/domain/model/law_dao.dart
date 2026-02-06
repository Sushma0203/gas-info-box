class DoItLaw {
  String? documentType;
  String? title;
  String? document;
  String? body;
  String? image;
  DoItLaw({
    this.documentType,
    this.title,
    this.document,
    this.body,
    this.image,
  });
  DoItLaw.fromJson(Map<String, dynamic> map) {
    this.documentType = map["Document Type"] ?? null;
    this.document = map['Documents'] ?? null;
    this.title = map['Title'] ?? null;
    this.body = map["Body"] ?? null;
    this.image = map["Image"] ?? null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["Document Type"] = this.documentType;
    data["Documents"] = this.document;
    data["Title"] = this.title;
    data["Body"] = this.body;
    data["Image"] = this.image;
    return data;
  }
}
