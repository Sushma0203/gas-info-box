import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/e_sifarish/model/failure_model.dart';
import 'package:network_service/network/failure_state.dart';

import '../../repo/sifarish_repo.dart';

part 'apply_sifaris_event.dart';

part 'apply_sifaris_state.dart';

class ApplySifarisBloc extends Bloc<ApplySifarisEvent, ApplySifarisStateImp> {
  ApplySifarisBloc() : super(ApplySifarisInitial()) {
    on<ApplySifarisEvent>((event, emit) {});
    on<LoadingApplyEvent>((event, emit) =>
        emit(state.copyWith(status: ApplySifarisStatus.initial)));
    on<SubmitSifarishEvent>(_onSifarisSubmit);
  }

  SifarisRepoImpl _repo = SifarisRepoImpl();

  void _onSifarisSubmit(SubmitSifarishEvent event, emit) async {
    emit(state.copyWith(status: ApplySifarisStatus.loading));
    DynamicFailure response = await _repo.applySifaris(event.body);
    response.fold((l) {
      emit(state.copyWith(
        status: ApplySifarisStatus.success,
      ));
    },
        (r) => emit(
            state.copyWith(status: ApplySifarisStatus.failure, failure: r)));
  }
}
