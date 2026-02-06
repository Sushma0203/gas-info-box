import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dto.dart';
import 'package:gas_flutter/feature/profile/domain/dao/kyc_model.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';

abstract class AuthRepo {
  FutureDynamicFailure login({
    required AuthDto dto,
  });
  FutureDynamicFailure signup({
    required AuthDto dto,
  });
  FutureDynamicFailure forgotPassword({
    required String mobileNumber,
  });
  FutureDynamicFailure checkPassIsCorrect({
    required String password,
  });
  FutureDynamicFailure verifyOtp({
    required String mobileNumber,
    required String otp,
    bool isFromForgotPass = false,
  });
  FutureDynamicFailure requestOtp({
    required String mobileNumber,
  });

  FutureDynamicFailure profileInfo();
  FutureDynamicFailure updateProfile({
    required MyProfileDao dto,
  });

  FutureDynamicFailure changePassword({
    required String oldPassword,
    required String newPassword,
    String? otp,
    String? mobileNumber,
    bool isFromForgetPass = false,
  });

  FutureDynamicFailure deleteAccount();
  FutureDynamicFailure verifyKyc({required KycRequest model});
  FutureDynamicFailure getKycProfile();
}
