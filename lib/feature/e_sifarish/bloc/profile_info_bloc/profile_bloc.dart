import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/e_sifarish/model/profile_model/profile_model.dart';
import 'package:gas_flutter/feature/e_sifarish/repo/sifaris_profile_repo.dart';
import 'package:network_service/network/failure_state.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileStateImp> {
  SifarisRepo _repo = SifarisRepo();
  ProfileBloc() : super(ProfileInitial()) {
    on<ProfileEvent>((event, emit) {});
    on<LoadingProfileEvent>((event, emit) => emit(
          state.copyWith(status: ProfileStatus.loading),
        ));
    on<ProfileInfoFetchEvent>((_fetchProfile));
    // on<UpdateprofileInfoEvent>(_updateProfile);
  }

  void _fetchProfile(ProfileInfoFetchEvent event, emit) async {
    DynamicFailure response = await _repo.fetchProfile();
    response.fold((l) {
      ProfileDataModel profileDataModel =
          ProfileDataModel.fromJson(l.data['data']);
      emit(state.copyWith(
          status: ProfileStatus.success, profileModel: profileDataModel));
    }, (r) => emit(state.copyWith(status: ProfileStatus.failure, failure: r)));
  }

  // void _updateProfile(UpdateprofileInfoEvent event, emit) async {
  //   add(LoadingProfileEvent());
  //   DynamicFailure resp = await _repo.(
  //     profileDataModel: event.updateModel,
  //   );

  //   resp.fold(
  //       (l) => emit(state.copyWith(
  //             status: ProfileStatus.updated,
  //           )),
  //       (r) => emit(state.copyWith(
  //             status: ProfileStatus.failure,
  //             failure: r,
  //           )));
  // }
}
