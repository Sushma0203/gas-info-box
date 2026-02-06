import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/article_dao.dart';
import 'package:gas_flutter/feature/home/domain/model/emegency_number_model.dart';
import 'package:gas_flutter/feature/home/domain/model/important_place_dao.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

class ImportantPlaceCubit
    extends BaseCubit<AbsNormalState<List<DoItImportantPlace>>> {
  ImportantPlaceCubit() : super(initialState<List<DoItImportantPlace>>());

  void resetState() => emit(initialState<List<DoItImportantPlace>>());

  void fetchDoItImportantPlaceber({bool isToRefresh = false}) async {
    if (isToRefresh) {
      emit(refreshState(null));
    }
    AbsNormalState<List<DoItImportantPlace>> updatedState =
        await callApiForList(
      absNormalState: state,
      apiCall: () =>
          getIt<HomeRepo>().getImportantPlaces(isToRefresh: isToRefresh),
      fromJson: DoItImportantPlace.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }
}
