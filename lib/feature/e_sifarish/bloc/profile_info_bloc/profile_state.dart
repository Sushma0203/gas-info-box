part of 'profile_bloc.dart';

enum ProfileStatus {
  initial,
  loading,
  success,
  failure,
  updated,
}

abstract class ProfileState extends Equatable {
  final ProfileStatus status;
  final ProfileDataModel profileModel;
  final FailureState? failure;

  const ProfileState({
    required this.status,
    required this.profileModel,
    required this.failure,
  });
  @override
  List<Object?> get props => [
        status,
        profileModel,
        failure,
      ];
}

class ProfileStateImp extends ProfileState {
  ProfileStateImp({
    required super.status,
    required super.profileModel,
    super.failure,
  });

  ProfileStateImp copyWith({
    ProfileStatus? status,
    ProfileDataModel? profileModel,
    FailureState? failure,
  }) {
    return ProfileStateImp(
      failure: failure ?? this.failure,
      profileModel: profileModel ?? this.profileModel,
      status: status ?? this.status,
    );
  }
}

class ProfileInitial extends ProfileStateImp {
  ProfileInitial()
      : super(
          profileModel: ProfileDataModel(),
          status: ProfileStatus.initial,
        );
}
