import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/doit_wada_model.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_dao.dart';
import 'package:network_service/network/failure_state.dart';

class DoitWardCubit extends BaseCubit<AbsNormalState<List<WardDao>>> {
  DoitWardCubit() : super(initialState<List<WardDao>>());

  void resetState() => emit(initialState<List<WardDao>>());

  void fetchWardList({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState<List<WardDao>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () => getIt<HomeRepo>().fetchTotalWards(
        isToRefresh: isToRefresh,
      ),
      fromJson: WardDao.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
