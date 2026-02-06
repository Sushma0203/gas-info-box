import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/nagarik_wada_patra_dao.dart';
import 'package:network_service/network/failure_state.dart';

class NagarikWadaPatraCubit
    extends BaseCubit<AbsPaginationState<List<NagarikWadaCategoryDao>>> {
  NagarikWadaPatraCubit()
      : super(initialPaginationState<List<NagarikWadaCategoryDao>>());

  void resetState() =>
      emit(initialPaginationState<List<NagarikWadaCategoryDao>>());

  void fetchSlider({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(refreshPaginationState(null));
    }
    AbsPaginationState<List<NagarikWadaCategoryDao>> updatedState =
        await callApiForPagination(
      isToRefresh: isToRefresh,
      absPaginationState: state,
      apiCall: () => getIt<HomeRepo>().fetchWadaPatra(
          queryFilter: PaginationFilterParamModel().copyWith(
        currentPage: state.currentPage,
      )),
      fromJson: NagarikWadaCategoryDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
