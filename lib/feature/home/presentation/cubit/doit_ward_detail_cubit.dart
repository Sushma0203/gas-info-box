import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_dao.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_detail_dao.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/ward_detail_dao.dart';
import 'package:network_service/network/failure_state.dart';

class DoitWardDetailCubit
    extends BaseCubit<AbsNormalState<List<WardDetailDao>>> {
  DoitWardDetailCubit() : super(initialState<List<WardDetailDao>>());

  void resetState() => emit(initialState<List<WardDetailDao>>());

  void fetchDetails({required int id}) async {
    emit(refreshState(null));
    AbsNormalState<List<WardDetailDao>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () => getIt<HomeRepo>().fetchWardDetails(
        wardId: id,
      ),
      fromJson: WardDetailDao.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
