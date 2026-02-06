// dataa class

import 'dart:io';

class RequestSuggestionDto {
  String? suggestionTopicId;
  String? remarks;
  String? suggestedByName;
  String? suggestedByMobile;
  File? documentUpload;

  Map<String, dynamic> toJson() => {
        'suggestion_topic_id': suggestionTopicId,
        'remarks': remarks,
        'suggested_by_name': suggestedByName,
        'suggested_by_mobile': suggestedByMobile,
      };

  RequestSuggestionDto({
    this.suggestionTopicId,
    this.remarks,
    this.suggestedByName,
    this.suggestedByMobile,
    this.documentUpload,
  });
}
