import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/widget/dialog/dialog_widget.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/routing/route_name.dart';
import 'package:gas_flutter/feature/auth/data/repo/auth_repo.dart';
import 'package:gas_flutter/feature/auth/presentation/screen/auth_otp_verification_screen.dart';
import 'package:gas_flutter/feature/profile/presentation/cubit/account_deletion_cubit.dart';
import 'package:network_service/network/failure_state.dart';

class AuthDeleteCheckPassCubit extends BaseCubit<AbsNormalState> {
  AuthDeleteCheckPassCubit() : super(initialState());

  void resetState() => emit(initialState());

  void checkPassIsCorrect(
      {bool isToRefresh = false, required String password}) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<AuthRepo>().checkPassIsCorrect(password: password),
      onSuccess: (v) {
        showCustomDialog(
          context: getIt<NavigationService>().getNavigationContext(),
          title: "Are you sure?",
          description: "Do you really want to proceed to Delete Account?",
          dialogType: DialogType.confirmation,
          onConfirm: () {
            getIt<NavigationService>()
                .getNavigationContext()
                .read<AccountDeletionCubit>()
                .deleteAccount();
          },
          onCancel: () => print("Cancelled"),
        );
      },
      onFailure: (FailureState r) {},
    );
    emit(updatedState);
  }
}
