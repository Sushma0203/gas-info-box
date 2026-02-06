import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_service_model.dart';
import 'package:gas_flutter/feature/health/data/repo/health_repo.dart';
import 'package:network_service/network/failure_state.dart';

class HealthDetailServiceListCubit
    extends BaseCubit<AbsPaginationState<List<DeparmentServiceModel>>> {
  HealthDetailServiceListCubit()
      : super(initialPaginationState<List<DeparmentServiceModel>>());

  void resetState() =>
      emit(initialPaginationState<List<DeparmentServiceModel>>());

  void fetchDetails({required String id, bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(refreshPaginationState(null));
    }
    AbsPaginationState<List<DeparmentServiceModel>> updatedState =
        await callApiForPagination(
      isToRefresh: true,
      absPaginationState: state,
      apiCall: () => getIt<HealthRepo>().fetchHealthServices(healthCareId: id),
      fromJson: DeparmentServiceModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
