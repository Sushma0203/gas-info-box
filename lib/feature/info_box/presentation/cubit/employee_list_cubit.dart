import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/representative_dao.dart';
import 'package:network_service/network/failure_state.dart';

class EmployeeListCubit extends BaseCubit<AbsNormalState<RepresentiveDao>> {
  EmployeeListCubit() : super(initialState());

  Future<void> fetchEmployee({
    bool isToRefresh = false,
  }) async {
    if (isToRefresh) {
      emit(
        refreshState(null),
      );
    }
    AbsNormalState<RepresentiveDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () => getIt<InfoBoxRepo>().fetchEmployee(
        queryParam: PaginationFilterParamModel(
          isToRefresh: isToRefresh,
          rowsPerPage: null,
        ),
      ),
      fromJson: RepresentiveDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
