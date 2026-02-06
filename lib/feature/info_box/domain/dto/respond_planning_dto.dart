// dataa class

import 'dart:io';

class RespondPlanningDto {
  String? planningId;
  String? remarks;
  String? statusId;

  Map<String, dynamic> toJson() => {
        'planning_id': planningId,
        'remarks': remarks,
        'status': statusId,
      };

  RespondPlanningDto({
    this.planningId,
    this.remarks,
    this.statusId,
  });
}
