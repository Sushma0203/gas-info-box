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
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

class ChangePasswordCubit extends BaseCubit<AbsNormalState> {
  ChangePasswordCubit() : super(initialState());

  void resetState() => emit(initialState());

  void changePass({
    required String oldPassword,
    required String newPassword,
    String? otp,
    String? mobileNumber,
    bool isFromForgetPass = false,
  }) async {
    emit(refreshState(null));
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<AuthRepo>().changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
        isFromForgetPass: isFromForgetPass,
        otp: otp,
        mobileNumber: mobileNumber,
      ),
      onSuccess: (v) {
        if (isFromForgetPass) {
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

          showSuccessToast(message: 'Password changed successfully');
        } else {
          showSuccessToast(message: 'Password changed successfully');
          getIt<NavigationService>()
              .pushNamedAndRemoveUntil(RouteName.gasLandingRoute, true);
        }
      },
      onFailure: (FailureState r) {
        showErrorToast(message: r.message ?? 'Failed to change password');
      },
    );

    emit(updatedState);
  }
}
