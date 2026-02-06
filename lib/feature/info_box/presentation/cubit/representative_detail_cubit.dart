import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:network_service/network/failure_state.dart';

class RepresentativeDetailCubit
    extends BaseCubit<AbsNormalState<RepresentiveDao>> {
  RepresentativeDetailCubit() : super(initialState<RepresentiveDao>());

  void resetState() => emit(initialState<RepresentiveDao>());

  void fetchDetails({required int id}) async {
    emit(refreshState(null));
    AbsNormalState<RepresentiveDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () =>
          getIt<InfoBoxRepo>().fetchRepresentativesDetails(id: id.toString()),
      fromJson: RepresentiveDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
