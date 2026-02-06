import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:network_service/network/failure_state.dart';

class EmployeeDetailCubit extends BaseCubit<AbsNormalState<EmployeeDao>> {
  EmployeeDetailCubit() : super(initialState<EmployeeDao>());

  void resetState() => emit(initialState<EmployeeDao>());

  void fetchDetails({required int id}) async {
    emit(refreshState(null));
    AbsNormalState<EmployeeDao> updatedState = await callApiForMap(
      absNormalState: state,
      apiCall: () =>
          getIt<InfoBoxRepo>().fetchEmployeesDetails(id: id.toString()),
      fromJson: EmployeeDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
