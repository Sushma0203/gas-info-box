import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_type_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class GunasoTypesListCubit
    extends BaseCubit<AbsNormalState<List<GunasoTypeDao>>> {
  GunasoTypesListCubit() : super(initialState());

  Future<void> fetchGunasoTypeList(
      {bool isToRefresh = false, bool isLoadAll = false}) async {
    if (isToRefresh) {
      emit(
        refreshState(null),
      );
    }
    AbsNormalState<List<GunasoTypeDao>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () => getIt<GunasoRepo>().gunasoTypeList(),
      fromJson: GunasoTypeDao.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
