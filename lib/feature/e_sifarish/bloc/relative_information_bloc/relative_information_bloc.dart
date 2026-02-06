import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/e_sifarish/model/profile_model/profile_model.dart';
import 'package:gas_flutter/feature/e_sifarish/repo/sifaris_profile_repo.dart';
import 'package:network_service/network/failure_state.dart';

part 'relative_information_event.dart';
part 'relative_information_state.dart';

class RelativeInformationBloc
    extends Bloc<RelativeInformationEvent, RelativeInfoStateImp> {
  final SifarisRepo _repo = SifarisRepo();
  RelativeInformationBloc() : super(RelativeInformationBlocInitial()) {
    on<RelativeInformationEvent>((event, emit) {});
    // on<FetchRelativeInfoEvent>((_fetchRelativeInfo));
    // on<UpdateRelativeInfoEvent>(_updateRelativeInfo);
    // on<AddRelativeInfoEvent>(_addRelativeInfo);
    on<LoadingEvent>(
      (event, emit) => emit(
        state.copyWith(
          status: RelativeInfoStatus.loading,
        ),
      ),
    );
  }

  // void _fetchRelativeInfo(FetchRelativeInfoEvent event, emit) async {
  //   if (event.isRefresh) {
  //     emit(RelativeInformationBlocInitial());
  //   }
  //   Either<dynamic, FailureState> response = await _repo.fetchRelativeInfo();
  //   response.fold((l) {
  //     List<ProfileDataModel> list = [];
  //     var data = l["data"];
  //     if (data != null) {
  //       for (var i in data) {
  //         list.add(ProfileDataModel.fromJson(i));
  //       }
  //     }
  //     emit(state.copyWith(
  //         status: RelativeInfoStatus.success, relativesDataModel: list));
  //   },
  //       (r) => emit(state.copyWith(
  //             status: RelativeInfoStatus.failure,
  //             failure: r,
  //           )));
  // }

  // void _updateRelativeInfo(UpdateRelativeInfoEvent event, emit) async {
  //   DynamicFailure resp = await _repo.updateRelativeInfo(
  //       relativeInfoModel: event.relativeInfoModel);
  //   resp.fold((l) {
  //     emit(
  //       state.copyWith(status: RelativeInfoStatus.updated),
  //     );
  //     add(FetchRelativeInfoEvent());
  //   },
  //       (r) => emit(
  //           state.copyWith(status: RelativeInfoStatus.failure, failure: r)));
  // }

  // void _addRelativeInfo(AddRelativeInfoEvent event, emit) async {
  //   DynamicFailure resp =
  //       await _repo.addRelativeInfo(relativeInfoModel: event.relativeInfoModel);
  //   resp.fold((l) {
  //     emit(
  //       state.copyWith(status: RelativeInfoStatus.added),
  //     );
  //     add(FetchRelativeInfoEvent());
  //   },
  //       (r) => emit(
  //           state.copyWith(status: RelativeInfoStatus.failure, failure: r)));
  // }
}
