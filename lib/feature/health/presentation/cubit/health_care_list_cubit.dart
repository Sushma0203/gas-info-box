import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/health/data/repo/health_repo.dart';
import 'package:gas_flutter/feature/health/domain/dao/health_care_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class HealthCareListCubit
    extends BaseCubit<AbsPaginationState<List<HealthCareDao>>> {
  HealthCareListCubit() : super(initialPaginationState());

  Future<void> fetchList({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<HealthCareDao>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () => getIt<HealthRepo>().fetchHealthCareList(
          queryParam: PaginationFilterParamModel().copyWith(
        currentPage: state.currentPage,
      )),
      fromJson: HealthCareDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    emit(updatedState);
  }

  void fetchHealthCare({required bool isToRefresh}) {}
}
