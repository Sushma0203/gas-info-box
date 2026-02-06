import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:meta/meta.dart';
import 'package:network_service/network/failure_state.dart';

import '../../model/sifaris_type_model.dart';
import '../../repo/sifarish_repo.dart';

part 'sifaris_type_event.dart';
part 'sifaris_type_state.dart';

class SifarisTypeBloc extends BaseBloc<SifarisTypeEvent, SifarisTypeStateImp> {
  SifarisTypeBloc() : super(SifarisTypeInitial()) {
    on<SifarisTypeEvent>((event, emit) {});
    on<SifarisTypeLoadingEvent>((event, emit) =>
        emit(state.copyWith(status: SifarisTypeStatus.loading)));
    on<FetchSifarishTypeEvent>(_onSifarisTypeFetch);
  }

  SifarisRepoImpl repo = SifarisRepoImpl();
  void _onSifarisTypeFetch(event, emit) async {
    AbsPaginationState<List<SifarisTypeModel>> updatedState =
        await callApiForPagination(
      absPaginationState: state.sifarisTypeList,
      apiCall: () => repo.fetchSifarishType(),
      fromJson: SifarisTypeModel.fromJson,
      onSuccess: (val) {},
      onFailure: (FailureState r) {},
      isToRefresh: true,
    );
    emit(state.copyWith(
      sifarisTypeList: updatedState,
    ));
  }
  //   Either<dynamic, FailureState> response = await repo.fetchSifarishType();
  //   response.fold((l) {
  //     List<SifarisTypeModel> list = [];
  //     var data = (l as Response)["data"]['data'];
  //     for (var i in data) {
  //       list.add(SifarisTypeModel.fromJson(i));
  //     }
  //     emit(state.copyWith(
  //         status: SifarisTypeStatus.success, sifarisTypeList: list));
  //   },
  //       (r) => emit(
  //           state.copyWith(status: SifarisTypeStatus.failure, failure: r)));
  // }
}
