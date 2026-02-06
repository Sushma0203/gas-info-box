class Failure {
  int? statusCode;
  bool? success;
  String? message;
  dynamic errorData;
  dynamic mobile;
  dynamic username;
  dynamic email;
  dynamic data;

  Failure({
    this.statusCode = 100,
    this.message,
    this.email,
    this.mobile,
    this.success = false,
    this.errorData,
  });

  Failure.fromJson(Map<String, dynamic> map) {
    statusCode = map['status_code'];
    message = map['message'];
    success = map['success'];
    data = map['data'];
    username = map['username'];
    email = map['email'];
  }
}
