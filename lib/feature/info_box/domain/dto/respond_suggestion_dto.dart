// dataa class

import 'dart:io';

class RespondSuggestionDto {
  String? suggestionId;
  String? remarks;
  String? statusId;

  Map<String, dynamic> toJson() => {
        'suggestion_id': suggestionId,
        'remarks': remarks,
        'status': statusId,
      };

  RespondSuggestionDto({
    this.suggestionId,
    this.remarks,
    this.statusId,
  });
}
