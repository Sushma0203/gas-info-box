import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';
import '../../model/filter_sifaris_model.dart';
import '../../model/my_sifaris_list_model.dart';
import '../../repo/sifarish_repo.dart';
part 'sifaris_list_event.dart';
part 'sifaris_list_state.dart';

@lazySingleton
class SifarisListBloc extends Bloc<SifarisListEvent, SifarisListStateImp> {
  SifarisListBloc() : super(SifarisListInitial()) {
    on<SifarisListEvent>((event, emit) {});
    on<LoadingEvent>((event, emit) => emit(
          SifarisListInitial(),
        ));
    on<FetchSifarishEvent>(_getSifarishList);
    on<ApplyFilterSifarisEvent>(_applySifarishFilter);
  }

  SifarisRepoImpl _repo = SifarisRepoImpl();

  void _getSifarishList(FetchSifarishEvent event, emit) async {
    DynamicFailure response = await _repo.fetchSifarisList(
      status: event.status,
    );

    response.fold((l) {
      List<MySifarisListModel> list = [];
      var data = l.data["data"];
      if (data != null) {
        for (var i in data) {
          list.add(MySifarisListModel.fromJson(i));
        }
      }
      emit(
        state.copyWith(status: SifariStatus.success, sifarishList: list),
      );
    }, (r) => emit(state.copyWith(status: SifariStatus.failure, failure: r)));
  }

  void _applySifarishFilter(ApplyFilterSifarisEvent event, emit) async {
    DynamicFailure response = await _repo.filterSifarisList(
      event.filterSifarisModel,
    );

    response.fold(
      (l) {
        List<MySifarisListModel> list = [];
        var data = l.data['data'];
        if (data != null) {
          for (var i in data) {
            list.add(MySifarisListModel.fromJson(i));
          }
        }
        emit(state.copyWith(status: SifariStatus.success, sifarishList: list));
      },
      (r) => emit(
        state.copyWith(
            status: SifariStatus.failure, failure: r, sifarishList: []),
      ),
    );
  }
}
