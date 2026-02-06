import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/palika_info_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class PalikaInfoCubit extends BaseCubit<AbsNormalState<PalikaInfoDao>> {
  PalikaInfoCubit() : super(initialState<PalikaInfoDao>());

  void resetState() => emit(initialState<PalikaInfoDao>());

  void fetchInfo() async {
    emit(refreshState(null));
    AbsNormalState<PalikaInfoDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<InfoBoxRepo>().fetchPalikaInfo(),
      fromJson: PalikaInfoDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
