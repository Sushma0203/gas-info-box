class FaqDao {
  int? id;
  int? palikaId;
  String? questionEn;
  String? questionNp;
  String? answerEn;
  String? answerNp;
  int? order;
  bool? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  FaqDao(
      {this.id,
      this.palikaId,
      this.questionEn,
      this.questionNp,
      this.answerEn,
      this.answerNp,
      this.order,
      this.isActive,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  FaqDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    palikaId = json['palika_id'];
    questionEn = json['question_en'];
    questionNp = json['question_np'];
    answerEn = json['answer_en'];
    answerNp = json['answer_np'];
    order = json['order'];
    isActive = json['is_active'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['palika_id'] = this.palikaId;
    data['question_en'] = this.questionEn;
    data['question_np'] = this.questionNp;
    data['answer_en'] = this.answerEn;
    data['answer_np'] = this.answerNp;
    data['order'] = this.order;
    data['is_active'] = this.isActive;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
