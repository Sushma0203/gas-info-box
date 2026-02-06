part of 'sifarish_detail_bloc.dart';

enum SifarishDetailStatus {
  initial,
  loading,
  success,
  failure,
}

abstract class SifarishDetailState extends Equatable {
  final SifarishDetailStatus status;
  final FailureState? failure;
  final SifarishDetailModel data;

  SifarishDetailState({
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

class SifarishDetailStateImp extends SifarishDetailState {
  SifarishDetailStateImp(
      {required super.status, required super.data, super.failure});

  SifarishDetailStateImp copyWith({
    SifarishDetailStatus? status,
    SifarishDetailModel? data,
    FailureState? failure,
  }) {
    return SifarishDetailStateImp(
      status: status ?? this.status,
      data: data ?? this.data,
      failure: failure ?? this.failure,
    );
  }
}

class SifarishDetailInitial extends SifarishDetailStateImp {
  SifarishDetailInitial()
      : super(
            status: SifarishDetailStatus.initial, data: SifarishDetailModel());
}
