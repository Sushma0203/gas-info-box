import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_topic_dao.dart';

class SuggestionlistDao {
  int? id;
  int? suggestionTopicId;
  String? suggestionProccessCode;
  dynamic suggestedBy;
  String? suggestedByName;
  String? suggestedByEmail;
  String? suggestedByMobile;
  String? suggestedByAddress;
  String? remarks;
  String? documentUpload;
  SuggestionTopicDao? suggestionTopic;
  String? createdAt;

  SuggestionlistDao(
      {this.id,
      this.suggestionTopicId,
      this.suggestionProccessCode,
      this.suggestedBy,
      this.suggestedByName,
      this.suggestedByEmail,
      this.suggestedByMobile,
      this.suggestedByAddress,
      this.remarks,
      this.documentUpload,
      this.createdAt,
      this.suggestionTopic});

  SuggestionlistDao.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    suggestionTopicId = json['suggestion_topic_id'];
    suggestionProccessCode = json['suggestion_proccess_code'];
    suggestedBy = json['suggested_by'];
    suggestedByName = json['suggested_by_name'];
    suggestedByEmail = json['suggested_by_email'];
    suggestedByMobile = json['suggested_by_mobile'];
    suggestedByAddress = json['suggested_by_address'];
    remarks = json['remarks'];
    createdAt = json['created_at'];
    documentUpload = json['document_upload'];
    suggestionTopic = json['suggestion_topic'] != null
        ? new SuggestionTopicDao.fromJson(json['suggestion_topic'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['suggestion_topic_id'] = this.suggestionTopicId;
    data['suggestion_proccess_code'] = this.suggestionProccessCode;
    data['suggested_by'] = this.suggestedBy;
    data['suggested_by_name'] = this.suggestedByName;
    data['suggested_by_email'] = this.suggestedByEmail;
    data['suggested_by_mobile'] = this.suggestedByMobile;
    data['suggested_by_address'] = this.suggestedByAddress;
    data['remarks'] = this.remarks;
    data['document_upload'] = this.documentUpload;
    if (this.suggestionTopic != String) {
      data['suggestion_topic'] = this.suggestionTopic!.toJson();
    }
    return data;
  }
}
