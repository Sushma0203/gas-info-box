import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/domain/model/emegency_number_model.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

class EmergencyNumberCubit
    extends BaseCubit<AbsNormalState<List<EmergencyNum>>> {
  EmergencyNumberCubit() : super(initialState<List<EmergencyNum>>());

  void resetState() => emit(initialState<List<EmergencyNum>>());

  void fetchEmergencyNumber({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState<List<EmergencyNum>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () =>
          getIt<HomeRepo>().getEmergencyNumbers(isToRefresh: isToRefresh),
      fromJson: EmergencyNum.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
