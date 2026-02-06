import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/tourist_place/data/repo/tourist_repo.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourist_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class TouristListCubit extends BaseCubit<AbsPaginationState<List<TouristDao>>> {
  TouristListCubit() : super(initialPaginationState());

  Future<void> fetchTouristList(
      {bool isToRefresh = false, required int categoryId}) async {
    if (isToRefresh) {
      emit(
        refreshPaginationState(null),
      );
    }
    AbsPaginationState<List<TouristDao>> updatedState =
        await callApiForPagination(
      absPaginationState: state,
      apiCall: () =>
          getIt<TouristRepo>().fetchTouristByCategories(categoryId: categoryId),
      fromJson: TouristDao.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: isToRefresh,
    );

    //sort data by display order
    updatedState.data
        ?.sort((a, b) => a.displayOrder?.compareTo(b.displayOrder ?? 0) ?? 0);

    emit(updatedState);
  }
}
