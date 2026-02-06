import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_request_dto.dart';
import 'package:gas_flutter/feature/gunaso/presentation/cubit/gunaso_list_cubit.dart';
import 'package:network_service/network/failure_state.dart';

class GunasoCancelCubit extends BaseCubit<AbsNormalState> {
  GunasoCancelCubit() : super(initialState());

  Future<void> cancelGunaso({
    required String id,
  }) async {
    emit(refreshState(null));
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<GunasoRepo>().cancelGunaso(
        id: id,
      ),
      onSuccess: (val) {
        showSuccessToast(message: "Gunaso Deleted Successfully");
        getIt<GunasoListCubit>()
            .fetchGunasoList(isToRefresh: true, param: null);
        getIt<NavigationService>().pop();
        getIt<NavigationService>().pop();
      },
      onFailure: (FailureState r) {
        showErrorToast(
          message: r.message ?? '',
        );
      },
    );

    emit(updatedState);
  }
}
