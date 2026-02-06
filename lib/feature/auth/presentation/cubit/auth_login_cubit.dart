import 'dart:developer';

import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_pref_func.dart';
import 'package:gas_flutter/core/local_storage/shared_pref/shared_prefs_keys.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/constant/auth_constant.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dao.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dto.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_otp_verification_screen.dart';
import 'package:gas_flutter/feature/home/domain/model/image_slider_model.dart';
import 'package:gas_flutter/feature/notification/service/fcm_generate_service.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class AuthLoginCubit extends BaseCubit<AbsNormalState<LoginDao>> {
  AuthLoginCubit() : super(initialState());

  void resetState() => emit(initialState());

  void loginApi(
      {bool isToRefresh = false,
      required AuthDto dto,
      String? password}) async {
    if (isToRefresh) {
      emit(
        refreshState(null),
      );
    }
    AbsNormalState<LoginDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<AuthRepo>().login(dto: dto),
      onSuccess: (v) {
        log('Login failed: ');
      },
      onFailure: (FailureState r) {
        log('Login failed: ${r.message}');
        // showToast(
        //   message: r.message ?? 'Login failed',
        //   type: ToastEnum.error,
        // );
      },
      fromJson: LoginDao.fromJson,
    );
    if (updatedState.absNormalStatus == AbsNormalStatus.success) {
      setString(
        key: SharedPrefsKeys.currentPassword,
        value: password ?? '',
      );

      setString(
        key: SharedPrefsKeys.userRole,
        value: updatedState.data?.role?.toLowerCase() ?? '',
      );
      setString(
        key: SharedPrefsKeys.accessToken,
        value: updatedState.data?.token ?? '',
      );
      setString(
        key: SharedPrefsKeys.currentUserId,
        value: updatedState.data?.id?.toString() ?? '',
      );
      emit(
        state.copyWith(
          absNormalStatus: AbsNormalStatus.success,
          data: updatedState.data,
        ),
      );

      getIt<NavigationService>()
          .pushNamedAndRemoveUntil(RouteName.gasLandingRoute, true);
      showToast(message: "Logged in successfully", type: ToastEnum.success);

      FcmGenerateService.generateFcm(
        triggerFcmSetupSuccess: () {},
        isAuthenticated: true,
      );
    } else if (updatedState.failure?.statusCode == 400) {
      emit(
        state.copyWith(
          absNormalStatus: AbsNormalStatus.error,
          failure: FailureState(
            message: 'Invalid Credentials',
            statusCode: 401,
          ),
        ),
      );
    } else if (updatedState.failure?.statusCode == 403) {
      getIt<NavigationService>().pushNamed(
        RouteName.otpVerificationScreenRoute,
        arguments: AuthOtpVerificationScreenArguments(
          isFromForgotPass: true,
          mobileNumber: updatedState.failure?.mobileNumber ?? '',
        ),
      );
      emit(
        state.copyWith(
          absNormalStatus: AbsNormalStatus.error,
          failure: FailureState(
            message: updatedState.failure?.data != null
                ? updatedState.failure?.data['is_activated']
                : 'Account not activated yet.',
            statusCode: 401,
          ),
        ),
      );
    } else {
      emit(
        state.copyWith(
          absNormalStatus: AbsNormalStatus.error,
          failure: updatedState.failure,
        ),
      );
    }

    // emit(updatedState);
  }
}
