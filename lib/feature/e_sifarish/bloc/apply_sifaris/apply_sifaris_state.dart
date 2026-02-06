part of 'apply_sifaris_bloc.dart';

enum ApplySifarisStatus {
  initial,
  loading,
  failure,
  success,
}

abstract class ApplySifarisState extends Equatable {
  final ApplySifarisStatus status;
  final FailureState? failure;
  final dynamic data;

  const ApplySifarisState({
    required this.status,
    this.failure,
    required this.data,
  });

  @override
  List<Object?> get props => [
        status,
        failure,
        data,
      ];
}

class ApplySifarisStateImp extends ApplySifarisState {
  ApplySifarisStateImp(
      {required super.status, super.failure, required super.data});

  ApplySifarisStateImp copyWith({
    FailureState? failure,
    ApplySifarisStatus? status,
    dynamic data,
  }) {
    return ApplySifarisStateImp(
      status: status ?? this.status,
      failure: failure ?? this.failure,
      data: data ?? this.data,
    );
  }
}

class ApplySifarisInitial extends ApplySifarisStateImp {
  ApplySifarisInitial()
      : super(
          status: ApplySifarisStatus.initial,
          data: null,
        );
}
