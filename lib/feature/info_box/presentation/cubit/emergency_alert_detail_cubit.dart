import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/emergency_alert/domain/dto/emergecy_alert_dto.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_list_dao.dart';
import 'package:network_service/network/failure_state.dart';

class EmergencyAlertDetailCubit
    extends BaseCubit<AbsNormalState<EmergecyAlertDto>> {
  EmergencyAlertDetailCubit() : super(initialState());

  void resetState() => emit(initialState());

  void fetchDetails({
    required int id,
  }) async {
    emit(refreshState(null));
    AbsNormalState<EmergecyAlertDto> updatedState = await callApiForMap(
      absNormalState: state,
      fromJson: EmergecyAlertDto.fromJson,
      apiCall: () => getIt<InfoBoxRepo>().fetchEmergencyAlertDetailById(
        id: id.toString(),
      ),
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
