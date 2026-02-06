import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/planning_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_progress_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/respond_suggestion_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class PlanningProgressListCubit
    extends BaseCubit<AbsPaginationState<List<PlanningProgressDao>>> {
  PlanningProgressListCubit() : super(initialPaginationState());

  void resetState() => emit(initialPaginationState());

  void planningProgresssList({required String planningId}) async {
    emit(refreshPaginationState(null));
    AbsPaginationState<List<PlanningProgressDao>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      fromJson: PlanningProgressDao.fromJson,
      isToRefresh: true,
      apiCall: () => getIt<InfoBoxRepo>().planningProgress(
        planningId: planningId,
      ),
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
