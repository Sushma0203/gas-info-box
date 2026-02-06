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
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/auth/domain/model/auth_dto.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_otp_verification_screen.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class AuthSignUpCubit extends BaseCubit<AbsNormalState> {
  AuthSignUpCubit() : super(initialState());

  void resetState() => emit(initialState());

  void signUpApi({bool isToRefresh = false, required AuthDto dto}) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<AuthRepo>().signup(dto: dto),
      onSuccess: (v) {
        Map<String, dynamic> data = v.data is Map
            ? v.data.containsKey('data')
                ? v.data['data']
                : v.data
            : v.data;
        if (!data['is_activated']) {
          getIt<NavigationService>().pushReplacementNamed(
            RouteName.otpVerificationScreenRoute,
            arguments: AuthOtpVerificationScreenArguments(
              mobileNumber: dto.mobileNumber ?? '',
            ),
          );
        }

        //  setString(
        //     key: SharedPrefsKeys.accessToken,
        //     value: data['token'],
        //   );
        //   getIt<NavigationService>()
        //       .pushNamedAndRemoveUntil(RouteName.homeScreen, true);
        //   showSuccessToast(
        //     message: "Logged in successfully",
        //   );
        // String token = v.data['data']['token'];
        // setString(
        //   key: SharedPrefsKeys.accessToken,
        //   value: token,
        // );
        // emit(
        //   state.copyWith(
        //     absNormalStatus: AbsNormalStatus.success,
        //   ),
        // );
        // getIt<NavigationService>()
        //     .pushNamedAndRemoveUntil(RouteName.homeScreen, true);
        // showSuccessToast(
        //   message: "Logged in successfully",
        // );
      },
      onFailure: (FailureState r) {
        log('this is trigged');

        String message = r.data != null && r.data is Map
            ? r.data.values
                .map((e) => '$e')
                .join('\n')
                .replaceAll('[', '')
                .replaceAll(']', '')
            // remove [] from above message

            : 'Something went wrong';

        emit(state.copyWith(
          absNormalStatus: AbsNormalStatus.error,
          failure: FailureState(
            message: message,
            statusCode: 400,
          ),
        ));
      },
    );
  }
}
