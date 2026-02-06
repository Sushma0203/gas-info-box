import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/info_box/data/repo/info_box_repo.dart';
import 'package:gas_flutter/feature/tourist_place/data/repo/tourist_repo.dart';
import 'package:gas_flutter/feature/tourist_place/domain/dao/tourise_category_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class TouristCategoryListCubit
    extends BaseCubit<AbsNormalState<List<TouriseCategoryDao>>> {
  TouristCategoryListCubit() : super(initialState());

  Future<void> fetchTouriseCategories({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(
        refreshState(null),
      );
    }
    AbsNormalState<List<TouriseCategoryDao>> updatedState =
        await callApiForList(
      absNormalState: state,
      apiCall: () => getIt<TouristRepo>().fetchCategories(),
      fromJson: TouriseCategoryDao.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
