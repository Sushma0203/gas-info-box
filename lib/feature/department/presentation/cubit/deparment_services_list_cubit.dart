import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/department/data/department_repo.dart';
import 'package:gas_flutter/feature/department/domain/model/deparment_service_model.dart';
import 'package:gas_flutter/feature/department/presentation/screen/department_services_screen.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class DeparmentServicesListCubit
    extends BaseCubit<AbsPaginationState<List<DeparmentServiceModel>>> {
  DeparmentServicesListCubit() : super(initialPaginationState());

  Future<void> fetchServices(
      {bool isToRefresh = false,
      required DepartmentServicesScreenArg arg}) async {
    if (isToRefresh) {
      emit(refreshPaginationState(null));
    }
    AbsPaginationState<List<DeparmentServiceModel>> updatedState =
        await callApiForPagination(
      isToRefresh: isToRefresh,
      absPaginationState: state,
      apiCall: () => getIt<DepartmentRepo>().fetchDeparmentServices(
        dto: arg,
        queryParam: PaginationFilterParamModel().copyWith(
          currentPage: state.currentPage,
        ),
      ),
      fromJson: DeparmentServiceModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
