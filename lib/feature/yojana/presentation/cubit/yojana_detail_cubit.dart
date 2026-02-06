import 'dart:ffi';

import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/bdms/data/repo/scan_repo.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_detail_model.dart';
import 'package:gas_flutter/feature/bdms/domain/scan_model.dart';
import 'package:gas_flutter/feature/yojana/data/repo/yojana_repo.dart';
import 'package:gas_flutter/feature/yojana/domain/yojana_detail_model.dart';
import 'package:network_service/network/failure_state.dart';

class YojanaDetailCubit extends BaseCubit<AbsNormalState<YojanaDetailModel>> {
  YojanaDetailCubit() : super(initialState<YojanaDetailModel>());

  void resetState() => emit(initialState<YojanaDetailModel>());

  void fetchDetails({required String id}) async {
    emit(refreshState(null));
    AbsNormalState<YojanaDetailModel> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<YojanaRepo>().fetchYojanaDetails(
        id: id,
      ),
      fromJson: YojanaDetailModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
