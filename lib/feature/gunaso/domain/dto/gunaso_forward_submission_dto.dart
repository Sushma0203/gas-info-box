class GunasoForwardSubmissionDto {
  int gunasoId;
  String? remarks;
  int? forwardedMemberId;
  String status;
  GunasoForwardSubmissionDto({
    required this.gunasoId,
    this.remarks,
    this.forwardedMemberId,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'handover_reason': remarks,
      if (status?.toLowerCase() == 'forward') 'to_user_id': forwardedMemberId,
      'status': status,
    };
  }
}
