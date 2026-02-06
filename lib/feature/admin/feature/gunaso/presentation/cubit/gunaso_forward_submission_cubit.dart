import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
import 'package:gas_flutter/feature/gunaso/domain/dao/gunaso_detail_dao.dart';
import 'package:gas_flutter/feature/gunaso/domain/dto/gunaso_forward_submission_dto.dart';
import 'package:network_service/network/failure_state.dart';

class GunasoForwardSubmissionCubit extends BaseCubit<AbsNormalState> {
  GunasoForwardSubmissionCubit() : super(initialState<GunasoDetailDao>());

  void resetState() => emit(initialState<GunasoDetailDao>());

  void submit({required GunasoForwardSubmissionDto dto}) async {
    emit(refreshState(null));
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<GunasoRepo>().submitForwardGunaso(
        dto: dto,
      ),
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
