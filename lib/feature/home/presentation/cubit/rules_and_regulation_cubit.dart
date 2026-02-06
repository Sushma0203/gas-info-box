import 'package:bloc/bloc.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/home/data/home_repo.dart';
import 'package:gas_flutter/feature/home/domain/model/law_dao.dart';
import 'package:equatable/equatable.dart';

class RulesAndRegulationCubit extends BaseCubit<AbsNormalState<List<DoItLaw>>> {
  RulesAndRegulationCubit() : super(initialState()) {}

  void fetchRules() async {
    emit(refreshState(null));
    AbsNormalState<List<DoItLaw>> updatedState = await callApiForList(
        absNormalState: state,
        apiCall: () => getIt<HomeRepo>().getDoitLaws(),
        fromJson: DoItLaw.fromJson,
        onSuccess: () {},
        onFailure: (val) {});

    emit(updatedState);
  }
}
