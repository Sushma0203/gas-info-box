import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/bdms/data/repo/scan_repo.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_detail_model.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_model.dart';
import 'package:network_service/network/failure_state.dart';

class ScanDetailCubit extends BaseCubit<AbsNormalState<ScanDetailModel>> {
  ScanDetailCubit() : super(initialState<ScanDetailModel>());

  void resetState() => emit(initialState<ScanDetailModel>());

  void fetchDetails({required String id}) async {
    emit(refreshState(null));
    AbsNormalState<ScanDetailModel> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<ScanRepo>().fetchScanDetails(
        id: id,
      ),
      fromJson: ScanDetailModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
