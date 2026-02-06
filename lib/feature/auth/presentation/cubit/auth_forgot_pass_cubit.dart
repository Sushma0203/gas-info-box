import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_otp_verification_screen.dart';
import 'package:network_service/network/failure_state.dart';

class AuthForgotPassCubit extends BaseCubit<AbsNormalState> {
  AuthForgotPassCubit() : super(initialState());

  void resetState() => emit(initialState());

  void forgotPassword(
      {bool isToRefresh = false, required String mobileNumber}) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () =>
          getIt<AuthRepo>().forgotPassword(mobileNumber: mobileNumber),
      onSuccess: (v) {
        getIt<NavigationService>().pushReplacementNamed(
          RouteName.otpVerificationScreenRoute,
          arguments: AuthOtpVerificationScreenArguments(
            mobileNumber: mobileNumber,
            isFromForgotPass: true,
          ),
        );
      },
      onFailure: (FailureState r) {},
    );
    emit(updatedState);
  }
}
