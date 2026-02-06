import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:network_service/network/failure_state.dart';

class EmergencyAlertRequestCubit extends BaseCubit<AbsNormalState> {
  EmergencyAlertRequestCubit() : super(initialState());

  Future<void> requestAlert({
    bool isToRefresh = false,
    required EmergecyAlertDto dto,
  }) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<InfoBoxRepo>().requestEmergencyAlert(
        dto: dto,
      ),
      onSuccess: (val) {
        showSuccessToast(
          message: "Emergency Alert Requested Successfully",
        );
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
