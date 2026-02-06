import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/department/data/department_repo.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_model.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class DeparmentListCubit
    extends BaseCubit<AbsPaginationState<List<DeparmentModel>>> {
  DeparmentListCubit() : super(initialPaginationState());

  Future<void> fetchDeparments({
    bool isToRefresh = false,
    bool isToLoadall = false,
  }) async {
    if (isToRefresh) {
      emit(refreshPaginationState(null));
    }
    AbsPaginationState<List<DeparmentModel>> updatedState =
        await callApiForPagination(
      isToRefresh: isToRefresh,
      absPaginationState: state,
      apiCall: () => getIt<DepartmentRepo>().fetchAllDepartments(
          queryParam: PaginationFilterParamModel().copyWith(
        currentPage: state.currentPage,
        isToRefresh: isToRefresh,
        rowsPerPage: isToLoadall ? 1000 : 15,
      )),
      fromJson: DeparmentModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
