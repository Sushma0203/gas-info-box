import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_service_model.dart';
import 'package:gas_flutter/feature/health/data/repo/health_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:network_service/network/failure_state.dart';

class HealthDetailEmployeeListCubit
    extends BaseCubit<AbsPaginationState<List<WardLevel>>> {
  HealthDetailEmployeeListCubit()
      : super(initialPaginationState<List<WardLevel>>());

  void resetState() => emit(initialPaginationState<List<WardLevel>>());

  void fetchDetails({required String id, bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(refreshPaginationState(null));
    }
    AbsPaginationState<List<WardLevel>> updatedState =
        await callApiForPagination(
      isToRefresh: true,
      absPaginationState: state,
      apiCall: () => getIt<HealthRepo>().fetchHealthEmployee(healthCareId: id),
      fromJson: WardLevel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
