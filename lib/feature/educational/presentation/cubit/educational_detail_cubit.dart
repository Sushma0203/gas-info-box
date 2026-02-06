import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/health/data/repo/health_repo.dart';
import 'package:gas_flutter/feature/health/domain/dao/health_care_detail_dao.dart';
import 'package:network_service/network/failure_state.dart';

class HealthCareDetailCubit extends BaseCubit<AbsNormalState<HealthDetailDao>> {
  HealthCareDetailCubit() : super(initialState<HealthDetailDao>());

  void resetState() => emit(initialState<HealthDetailDao>());

  void fetchDetails({required String id}) async {
    emit(refreshState(null));
    AbsNormalState<HealthDetailDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<HealthRepo>().fetchHealthServices(healthCareId: id),
      fromJson: HealthDetailDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
