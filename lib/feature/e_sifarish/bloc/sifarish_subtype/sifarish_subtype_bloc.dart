import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/feature/e_sifarish/bloc/sifarish_subtype/sifarish_subtype_state.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifaris_type_model.dart';
import 'package:network_service/network/failure_state.dart';
import '../../model/sifarish_subtype_model.dart';
import '../../repo/sifarish_repo.dart';
part 'sifarish_subtype_event.dart';

class SifarishSubtypeBloc
    extends BaseBloc<SifarishSubtypeEvent, SifarishSubtypeStateImp> {
  SifarishSubtypeBloc() : super(SifarishSubtypeInitial()) {
    on<SifarishSubtypeEvent>((event, emit) {});
    on<LoadingEvent>((event, emit) =>
        emit(state.copyWith(status: SifarishSubTypeStatus.loading)));
    on<FetchSifarishSubtypeEvent>(_onSubtypeFetch);
  }
  SifarisRepoImpl repo = SifarisRepoImpl();

  void _onSubtypeFetch(FetchSifarishSubtypeEvent event, emit) async {
    AbsPaginationState<List<SifarisSubtypeModel>> updatedState =
        await callApiForPagination(
      absPaginationState: state.subtypeList,
      apiCall: () => repo.fetchSifarishSubtypeType(event.id),
      fromJson: SifarisSubtypeModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: true,
    );
    emit(state.copyWith(
      subtypeList: updatedState,
    ));
  }
}
