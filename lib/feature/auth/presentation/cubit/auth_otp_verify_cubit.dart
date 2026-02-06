import 'package:fluttertoast/fluttertoast.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dao.dart';
import 'package:gas_flutter/feature/notification/service/fcm_generate_service.dart';
import 'package:gas_flutter/feature/profile/presentation/screen/change_password_screen.dart';
import 'package:network_service/network/failure_state.dart';

class AuthOtpVerifyCubit extends BaseCubit<AbsNormalState> {
  AuthOtpVerifyCubit() : super(initialState());

  void resetState() => emit(initialState());

  void otpVerify({
    bool isToRefresh = false,
    required String otp,
    required String mobileNumber,
  }) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<AuthRepo>().verifyOtp(
        mobileNumber: mobileNumber,
        otp: otp,
      ),
      onSuccess: (v) {
        LoginDao? login = v.data != null
            ? v.data is Map
                ? LoginDao.fromJson(v.data['data'])
                : v.data
            : null;

        setString(
          key: SharedPrefsKeys.accessToken,
          value: login?.token ?? '',
        );

        setString(
          key: SharedPrefsKeys.userRole,
          value: login?.role?.toLowerCase() ?? '',
        );
        getIt<NavigationService>()
            .pushNamedAndRemoveUntil(RouteName.gasLandingRoute, true);
        showToast(message: "Logged in successfully", type: ToastEnum.success);

        FcmGenerateService.generateFcm(
          triggerFcmSetupSuccess: () {},
          isAuthenticated: true,
        );

        showToast(
          message: 'User Activated Successfully',
          type: ToastEnum.success,
        );
      },
      onFailure: (FailureState r) {
        if (r.statusCode == 403) {
          getIt<NavigationService>().pushNamedAndRemoveUntil(
            RouteName.gasLandingRoute,
            true,
          );
          showToast(
            message: 'User Activated Successfully',
            type: ToastEnum.success,
          );
        }
      },
    );
    emit(updatedState);
  }

  void forgetPassOtpVerify({
    bool isToRefresh = false,
    required String otp,
    required String mobileNumber,
  }) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<AuthRepo>().verifyOtp(
        mobileNumber: mobileNumber,
        otp: otp,
        isFromForgotPass: true,
      ),
      onSuccess: (v) {
        showToast(
            message: "OTP Verified Successfully", type: ToastEnum.success);
        getIt<NavigationService>().pushNamed(
          RouteName.changePassword,
          arguments: ChangePassArg(
            otp: otp,
            mobileNumber: mobileNumber,
            isFromForgetPass: true,
          ),
        );
      },
      onFailure: (FailureState r) {},
    );
    emit(updatedState);
  }
}
