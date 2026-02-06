import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/app_template/model/pagination_model.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/profile/domain/dao/faq_dao.dart';
import 'package:network_service/network/failure_state.dart';

class FaqListCubit extends BaseCubit<AbsPaginationState<List<FaqDao>>> {
  FaqListCubit() : super(initialPaginationState());

  void resetState() => emit(initialPaginationState<List<FaqDao>>());

  void fetchFaqList({
    bool isRefresh = false,
  }) async {
    if (isRefresh) {
      emit(refreshPaginationState(null));
    }
    emit(refreshPaginationState(null));
    AbsPaginationState<List<FaqDao>> updatedState = await callApiForPagination(
      isToRefresh: isRefresh,
      absPaginationState: state,
      apiCall: () => getIt<InfoBoxRepo>().faqList(
          queryParam: PaginationFilterParamModel().copyWith(
        currentPage: state.currentPage,
      )),
      fromJson: FaqDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
