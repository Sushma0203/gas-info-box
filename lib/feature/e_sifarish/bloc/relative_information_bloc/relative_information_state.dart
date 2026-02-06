part of 'relative_information_bloc.dart';

enum RelativeInfoStatus {
  initial,
  loading,
  success,
  failure,
  added,
  updated,
}

abstract class RelativeInformationState extends Equatable {
  final FailureState? failure;
  final RelativeInfoStatus status;
  final List<ProfileDataModel> relativesDataModel;
  const RelativeInformationState({
    required this.failure,
    required this.status,
    required this.relativesDataModel,
  });

  @override
  List<Object?> get props => [failure, status, relativesDataModel];
}

class RelativeInfoStateImp extends RelativeInformationState {
  RelativeInfoStateImp({
    super.failure,
    required super.status,
    required super.relativesDataModel,
  });
  RelativeInfoStateImp copyWith({
    FailureState? failure,
    RelativeInfoStatus? status,
    List<ProfileDataModel>? relativesDataModel,
  }) {
    return RelativeInfoStateImp(
      failure: failure ?? this.failure,
      status: status ?? this.status,
      relativesDataModel: relativesDataModel ?? this.relativesDataModel,
    );
  }
}

class RelativeInformationBlocInitial extends RelativeInfoStateImp {
  RelativeInformationBlocInitial()
      : super(
          status: RelativeInfoStatus.initial,
          relativesDataModel: <ProfileDataModel>[],
        );
}
