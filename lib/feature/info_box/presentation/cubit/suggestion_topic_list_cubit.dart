import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/program_level_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/service_area_dao.dart';
import 'package:gas_flutter/feature/info_box/domain/dao/suggestion_topic_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class SuggestionTopicListCubit
    extends BaseCubit<AbsPaginationState<List<SuggestionTopicDao>>> {
  SuggestionTopicListCubit() : super(initialPaginationState());

  Future<void> fetchSuggestionList({
    bool isToRefresh = false,
  }) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<SuggestionTopicDao>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () => getIt<InfoBoxRepo>().fetchSuggestionTopicList(),
      fromJson: SuggestionTopicDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    emit(updatedState);
  }
}
