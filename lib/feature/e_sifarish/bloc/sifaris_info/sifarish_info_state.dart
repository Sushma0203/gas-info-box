part of 'sifarish_info_bloc.dart';

enum SifarishInfoStatus {
  initial,
  loading,
  success,
  failure,
}

abstract class SifarishInfoState extends Equatable {
  final SifarishInfoStatus status;
  final List<SifarisInfoModel> sifarisInfoModel;
  final FailureState? failure;
  const SifarishInfoState({
    required this.status,
    required this.sifarisInfoModel,
    this.failure,
  });

  @override
  List<Object?> get props => [status, sifarisInfoModel, failure];
}

class SifarishInfoImp extends SifarishInfoState {
  SifarishInfoImp({
    required super.status,
    required super.sifarisInfoModel,
    super.failure,
  });
  SifarishInfoImp copyWith({
    final SifarishInfoStatus? status,
    final List<SifarisInfoModel>? sifarisInfoModel,
    final FailureState? failure,
  }) {
    return SifarishInfoImp(
      sifarisInfoModel: sifarisInfoModel ?? this.sifarisInfoModel,
      status: status ?? this.status,
      failure: failure ?? this.failure,
    );
  }
}

class SifarishInfoInitial extends SifarishInfoImp {
  SifarishInfoInitial()
      : super(
          sifarisInfoModel: <SifarisInfoModel>[],
          status: SifarishInfoStatus.initial,
        );
}
