import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/admin/feature/gunaso/domain/dao/gunaso_forward_member_dao.dart';
import 'package:gas_flutter/feature/gunaso/data/repo/gunaso_repo.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:network_service/network/failure_state.dart';

class GunasoManagementUserListCubit
    extends BaseCubit<AbsPaginationState<List<GunasoUserDao>>> {
  GunasoManagementUserListCubit() : super(initialPaginationState());

  Future<void> fetchEmployee({
    bool isToRefresh = false,
  }) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<GunasoUserDao>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () => getIt<GunasoRepo>().gunasoUserList(
          queryParam: PaginationFilterParamModel().copyWith(
        currentPage: state.currentPage,
        isToRefresh: isToRefresh,
      )),
      fromJson: GunasoUserDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    emit(updatedState);
  }
}
