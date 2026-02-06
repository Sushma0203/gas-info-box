import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_pagination_state.dart';
import 'package:gas_flutter/feature/e_sifarish/model/sifarish_subtype_model.dart';
import 'package:network_service/network/failure_state.dart';

enum SifarishSubTypeStatus {
  initial,
  loading,
  failure,
  success,
}

abstract class SifarishSubtypeState extends Equatable {
  final SifarishSubTypeStatus status;
  final FailureState? failure;
  final AbsPaginationState<List<SifarisSubtypeModel>> subtypeList;

  SifarishSubtypeState({
    required this.status,
    this.failure,
    required this.subtypeList,
  });

  @override
  List<Object?> get props => [
        status,
        failure,
        subtypeList,
      ];
}

class SifarishSubtypeStateImp extends SifarishSubtypeState {
  SifarishSubtypeStateImp(
      {required super.status, required super.subtypeList, super.failure});

  SifarishSubtypeStateImp copyWith({
    SifarishSubTypeStatus? status,
    FailureState? failure,
    AbsPaginationState<List<SifarisSubtypeModel>>? subtypeList,
  }) {
    return SifarishSubtypeStateImp(
        status: status ?? this.status,
        subtypeList: subtypeList ?? this.subtypeList,
        failure: failure ?? this.failure);
  }
}

class SifarishSubtypeInitial extends SifarishSubtypeStateImp {
  SifarishSubtypeInitial()
      : super(
          status: SifarishSubTypeStatus.initial,
          subtypeList: initialPaginationState(),
        );
}
