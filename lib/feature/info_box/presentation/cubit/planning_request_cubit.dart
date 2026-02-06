import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/enums/apps_enum.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/employee_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dto/request_planning_dto.dart';
import 'package:gas_flutter/feature/info_box/presentation/cubit/planning_list_cubit.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

class PlanningRequestCubit extends BaseCubit<AbsNormalState> {
  PlanningRequestCubit() : super(initialState());

  void resetState() => emit(initialState());

  void requestPlanning({required RequestPlanningDto dto}) async {
    emit(refreshState(null));
    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<InfoBoxRepo>().requestPlanning(
        dto: dto,
      ),
      onSuccess: (val) {
        showToast(
          message:
              'योजना सफलतापूर्वक पेश गरिएको छ। \n हामी चाँडै अध्ययन गरी जानकारी गराउनेछौं। धन्यवाद!',
          type: ToastEnum.success,
        );

        getIt<NavigationService>().pop();
        getIt<PlanningListCubit>().fetchPlanningList(isToRefresh: true);
      },
      onFailure: (FailureState r) {
        showToast(message: r.message ?? '', type: ToastEnum.error);
      },
    );

    emit(updatedState);
  }
}
