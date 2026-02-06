class FailureState {
  FailureState({this.message, this.statusCode, this.data, this.mobileNumber});

  FailureState.fromJson(Map<String, dynamic> json) {
    message = json['message'] != null
        ? ServerMessage.fromJson(json['message']).msgEn
        : null;
    statusCode = json['status_code'];
    data = json['data'] ?? json['validation_error'];
    mobileNumber = json['mobile_no'];
  }
  String? message;
  int? statusCode;
  dynamic data;
  String? mobileNumber;

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "status_code": statusCode,
      "data": data,
    };
  }

  FailureState copyWith({
    String? message,
    int? statusCode,
    dynamic data,
    String? mobileNumber,
  }) {
    return FailureState(
      data: data ?? this.data,
      message: message ?? this.message,
      statusCode: statusCode ?? this.statusCode,
      mobileNumber: mobileNumber ?? this.mobileNumber,
    );
  }
}

class ServerMessage {
  String? msgEn;
  String? msgNp;
  ServerMessage.fromJson(Map<String, dynamic> json) {
    msgEn = json['nep_msg'];
    msgNp = json['eng_msg'];
  }
}
