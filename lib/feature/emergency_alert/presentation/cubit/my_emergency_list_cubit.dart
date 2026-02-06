import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dao/emegency_alert_dao.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class MyEmergencyListCubit
    extends BaseCubit<AbsPaginationState<List<EmergecyAlertDto>>> {
  MyEmergencyListCubit() : super(initialPaginationState());

  // reset state
  void resetState() {
    emit(initialPaginationState());
  }

  Future<void> fetchEmergencyAlertList({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<EmergecyAlertDto>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () => getIt<InfoBoxRepo>().fetchMyEmergencyAlertRequestList(),
      fromJson: EmergecyAlertDto.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    emit(updatedState);
  }

  // Future<void> fetchEmergencyDetails({bool isToRefresh = false}) async {
  //   if (isToRefresh) {
  //     emit(
  //       refreshPaginationState(null),
  //     );
  //   }
  //   AbsPaginationState<List<EmergecyAlertDto>> updatedState =
  //       await callApiForPagination(
  //     absPaginationState: state,
  //     apiCall: () => getIt<InfoBoxRepo>().fetchMyEmergencyAlertRequestList(),
  //     fromJson: EmergecyAlertDto.fromJson,
  //     onSuccess: (val) {},
  //     onFailure: (FailureState r) {},
  //     isToRefresh: isToRefresh,
  //   );

  //   emit(updatedState);
  // }
}
