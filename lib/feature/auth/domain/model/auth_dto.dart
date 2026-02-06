import 'dart:io';

class AuthDto {
  String? name;
  String? email;
  String? username;
  String? mobileNumber;

  String? password;
  String? confirmPass;
  String? wardNo;
  String? gender;
  File? file;

  AuthDto({
    this.name,
    this.email,
    this.username,
    this.password,
    this.confirmPass,
    this.mobileNumber,
    this.wardNo,
    this.gender,
    this.file,
  });

  Map<String, dynamic> toJson() {
    return {
      if (name != null) ...{"name": name},
      if (email != null) ...{"email": email},
      if (username != null) ...{"username": username},
      if (mobileNumber != null) ...{"mobile_no": mobileNumber},
      if (password != null) ...{"password": password},
      if (confirmPass != null) ...{'confirm_password': confirmPass},
      if (wardNo != null) ...{'ward_no': wardNo},
      if (gender != null) ...{"gender_id": gender},
      if (file != null) ...{
        'file': file!.path,
      },
    };
  }
}
