import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';
import '../../model/sifarish_detail_model.dart';
import '../../repo/sifarish_repo.dart';

part 'sifarish_detail_event.dart';

part 'sifarish_detail_state.dart';

@lazySingleton
class SifarishDetailBloc
    extends Bloc<SifarishDetailEvent, SifarishDetailStateImp> {
  SifarishDetailBloc() : super(SifarishDetailInitial()) {
    on<SifarishDetailEvent>((event, emit) {});
    on<LoadingEvent>((event, emit) => emit(SifarishDetailInitial()));
    on<FetchSifarishDetailEvent>(_onSifarishDetailFetch);
  }

  SifarisRepoImpl _repo = SifarisRepoImpl();

  void _onSifarishDetailFetch(FetchSifarishDetailEvent event, emit) async {
    DynamicFailure response = await _repo.getSifarishDetail(event.id);
    response.fold((l) {
      SifarishDetailModel detailModel = SifarishDetailModel();
      var data = l.data["data"];
      if (data != null) {
        detailModel = SifarishDetailModel.fromJson(data);
      }
      emit(state.copyWith(
        status: SifarishDetailStatus.success,
        data: detailModel,
      ));
    },
        (r) => emit(state.copyWith(
              status: SifarishDetailStatus.failure,
              failure: r,
            )));
  }
}
