import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dto.dart';
import 'package:gas_flutter/feature/profile/domain/dao/kyc_model.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

@LazySingleton(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final String _loginUrl = '/login';
  final String _signup = '/register';
  final String _profileInfoUrl = '/userInfo';
  final String _requestOtp = '/otpReset';
  final String _verifyOtp = '/verifyOtp';
  final String _forgotPass = '/forgetPassword';
  final String _forgotPassVerifyOtp = '/forget_verifyOtp';
  final String _forgetchangePassword = '/ChangeNewPassword';
  final String _checkCorrectPassword = '/check-passowrd';
  final String _getKycProfile = '/applicant-profile';

  final String _verifyKyc = '/kyc-verify';

  @override
  FutureDynamicFailure login({
    required AuthDto dto,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _loginUrl,
      apiMethods: ApiMethods.post,
      body: dto.toJson(),
    );
  }

  @override
  FutureDynamicFailure signup({
    required AuthDto dto,
  }) {
    return dto.file == null
        ? getIt<BaseApiRequest>().getResponse(
            endPoint: _signup,
            apiMethods: ApiMethods.post,
            body: dto.toJson(),
          )
        : getIt<BaseApiRequest>().uploadAnySingleFile(
            endPoint: _signup,
            // apiMethods: ApiMethods.post,
            file: dto.file ?? File(''),
            formData: FormData.fromMap(
              dto.toJson(),
            ),
            key: 'file',
            uploadType: UploadType.media,
            unAuthorizedCallBack: () {
              // AppClearService().clearAppData();
            },
            loadingIndicatorCallBack: () {});
  }

  @override
  FutureDynamicFailure verifyOtp({
    required String mobileNumber,
    required String otp,
    bool isFromForgotPass = false,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: isFromForgotPass ? _forgotPassVerifyOtp : _verifyOtp,
      apiMethods: ApiMethods.post,
      body: {
        'mobile_no': mobileNumber,
        'otp': otp,
      },
    );
  }

  @override
  FutureDynamicFailure forgotPassword({
    required String mobileNumber,
  }) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _forgotPass,
      apiMethods: ApiMethods.post,
      body: {
        'mobile_no': mobileNumber,
      },
    );
  }

  @override
  FutureDynamicFailure profileInfo() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _profileInfoUrl,
      unAuthorizedCallBack: () {
        // AppClearService().clearAppData();
      },
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure requestOtp({required String mobileNumber}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _requestOtp,
      apiMethods: ApiMethods.post,
      body: {
        'mobile_no': mobileNumber,
      },
    );
  }

  @override
  FutureDynamicFailure changePassword(
      {required String oldPassword,
      required String newPassword,
      String? otp,
      String? mobileNumber,
      bool isFromForgetPass = false}) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: isFromForgetPass ? _forgetchangePassword : '/changePassword',
      apiMethods: ApiMethods.post,
      body: {
        if (!isFromForgetPass) ...{
          'current_password': oldPassword,
        },
        if (isFromForgetPass) ...{
          'mobile_no': mobileNumber,
          'otp': otp,
        },
        'confirm_password': newPassword,
        'new_password': newPassword,
      },
    );
  }

  @override
  FutureDynamicFailure updateProfile({required MyProfileDao dto}) {
    return dto.file == null
        ? getIt<BaseApiRequest>().getResponse(
            endPoint: _profileInfoUrl,
            apiMethods: ApiMethods.post,
            body: dto.toJson(),
            unAuthorizedCallBack: () {
              // AppClearService().clearAppData();
            },
          )
        : getIt<BaseApiRequest>().uploadAnySingleFile(
            endPoint: _profileInfoUrl,
            file: dto.file ?? File(''),
            formData: FormData.fromMap(
              dto.toJson(),
            ),
            key: 'image',
            uploadType: UploadType.jpg,
            unAuthorizedCallBack: () {},
            loadingIndicatorCallBack: () {},
          );
  }

  @override
  FutureDynamicFailure deleteAccount() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '/deactivate-user',
      apiMethods: ApiMethods.delete,
    );
  }

  @override
  FutureDynamicFailure checkPassIsCorrect({required String password}) {
    return getIt<BaseApiRequest>().getResponse(
        endPoint: _checkCorrectPassword,
        apiMethods: ApiMethods.post,
        body: {
          'password': password,
        });
  }

  @override
  FutureDynamicFailure verifyKyc({required KycRequest model}) {
    // if (model.citizenshipFront != null &&
    //     (model.citizenshipFront?.startsWith('https') ?? false)) {
    //   model.citizenshipFront = null;
    // }
    // if (model.citizenshipBack != null &&
    //     (model.citizenshipBack?.startsWith('https') ?? false)) {
    //   model.citizenshipBack = null;
    // }
    return (model.citizenshipFront?.startsWith('https') ?? false) &&
            (model.citizenshipBack?.startsWith('https') ?? false)
        ? getIt<BaseApiRequest>().getResponse(
            endPoint: _verifyKyc,
            apiMethods: ApiMethods.post,
            body: model.toJson(),
            unAuthorizedCallBack: () {
              // AppClearService().clearAppData();
            },
          )
        : (model.citizenshipFront?.startsWith('https') ?? false) &&
                model.citizenshipBack == null
            ? getIt<BaseApiRequest>().uploadAnySingleFile(
                endPoint: _verifyKyc,
                file: File(model.citizenshipFront ?? ''),
                formData: FormData.fromMap(model.toJson()),
                key: 'ctzn_front',
                loadingIndicatorCallBack: () {},
                uploadType: UploadType.media,
                unAuthorizedCallBack: () {
                  // AppClearService().clearAppData();
                },
              )
            : model.citizenshipFront == null &&
                    (model.citizenshipBack?.startsWith('https') ?? false)
                ? getIt<BaseApiRequest>().uploadAnySingleFile(
                    endPoint: _verifyKyc,
                    file: File(model.citizenshipBack ?? ''),
                    formData: FormData.fromMap(model.toJson()),
                    key: 'ctzn_back',
                    loadingIndicatorCallBack: () {},
                    uploadType: UploadType.media,
                    unAuthorizedCallBack: () {
                      // AppClearService().clearAppData();
                    },
                  )
                : getIt<BaseApiRequest>().uploadAnyMultipleFile(
                    key: 'file',
                    endPoint: _verifyKyc,
                    files: [
                      File(model.citizenshipFront ?? ''),
                      File(model.citizenshipBack ?? '')
                    ],
                    formData: FormData.fromMap(
                      model.toJson(),
                    ),
                    keys: ['ctzn_front', 'ctzn_back'],
                    uploadType: UploadType.media,
                    unAuthorizedCallBack: () {
                      // AppClearService().clearAppData();
                    },
                    loadingIndicatorCallBack: () {},
                  );
  }

  @override
  FutureDynamicFailure getKycProfile() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _getKycProfile,
      apiMethods: ApiMethods.get,
    );
  }
}
