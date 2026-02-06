import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/public_service_summary_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PublicServiceSummaryCubit
    extends Cubit<AbsNormalState<List<PublicServiceSummaryModel>>>
    with APICallMethodMx {
  PublicServiceSummaryCubit() : super(initialState());

  void fetchPublicServiceSummary() async {
    emit(refreshState(null));
    AbsNormalState<List<PublicServiceSummaryModel>> updatedState =
        await callApiForList(
            absNormalState: state,
            apiCall: () => getIt<HomeRepo>().fetchSummaryData(),
            fromJson: PublicServiceSummaryModel.fromJson,
            onFailure: (r) {},
            onSuccess: () {});
    emit(updatedState);
  }
}
