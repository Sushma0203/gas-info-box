import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_detail_dao.dart';
import 'package:network_service/network/failure_state.dart';

class GunasoDetailCubit extends BaseCubit<AbsNormalState<GunasoDetailDao>> {
  GunasoDetailCubit() : super(initialState<GunasoDetailDao>());

  void resetState() => emit(initialState<GunasoDetailDao>());

  void fetchDetails({required String id}) async {
    emit(refreshState(null));
    AbsNormalState<GunasoDetailDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<GunasoRepo>().fetchGunasoDetails(
        id: id,
      ),
      fromJson: GunasoDetailDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
