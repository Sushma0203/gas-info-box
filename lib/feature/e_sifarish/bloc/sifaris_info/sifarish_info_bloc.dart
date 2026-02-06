import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';
import '../../model/sifaris_info_model.dart';
import '../../repo/sifarish_repo.dart';

part 'sifarish_info_event.dart';
part 'sifarish_info_state.dart';

@lazySingleton
class SifarishInfoBloc extends Bloc<SifarishInfoEvent, SifarishInfoImp> {
  SifarisRepoImpl _repo = SifarisRepoImpl();
  SifarishInfoBloc() : super(SifarishInfoInitial()) {
    on<SifarishInfoEvent>((event, emit) {});

    on<FetchSifarishInfoEvent>(_fetchSifarishInfo);
  }

  Future<void> _fetchSifarishInfo(FetchSifarishInfoEvent event, emit) async {
    DynamicFailure response = await _repo.getSifarisInfoList();
    response.fold(
      (l) {
        List<SifarisInfoModel> list = [];
        var data = l.data["data"];
        if (data != null) {
          for (var i in data) {
            list.add(SifarisInfoModel.fromJson(i));
          }
        }
        emit(state.copyWith(
          status: SifarishInfoStatus.success,
          sifarisInfoModel: list,
        ));
      },
      (r) => emit(
        state.copyWith(
          status: SifarishInfoStatus.failure,
          failure: r,
        ),
      ),
    );
  }
}
