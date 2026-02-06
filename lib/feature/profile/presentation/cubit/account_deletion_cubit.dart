import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/core/service/app_clear_service.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/profile/domain/dao/my_profile_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

class AccountDeletionCubit extends BaseCubit<AbsNormalState> {
  AccountDeletionCubit() : super(initialState());

  void resetState() => emit(initialState());

  void deleteAccount() async {
    emit(refreshState(null));
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<AuthRepo>().deleteAccount(),
      onSuccess: (val) {
        AppClearService().clearAppData();
      },
      onFailure: (FailureState r) {
        showErrorToast(message: r.message ?? 'Failed to delete account');
      },
    );

    emit(updatedState);
  }
}
