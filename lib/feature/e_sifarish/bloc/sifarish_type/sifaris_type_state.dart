part of 'sifaris_type_bloc.dart';

enum SifarisTypeStatus {
  initial,
  loading,
  failure,
  success,
}

@immutable
abstract class SifarisTypeState extends Equatable {
  final SifarisTypeStatus status;
  final AbsPaginationState<List<SifarisTypeModel>> sifarisTypeList;
  final FailureState? failure;

  SifarisTypeState({
    required this.status,
    required this.sifarisTypeList,
    this.failure,
  });

  List<Object?> get props => [
        status,
        sifarisTypeList,
        failure,
      ];
}

class SifarisTypeStateImp extends SifarisTypeState {
  SifarisTypeStateImp({
    required super.status,
    required super.sifarisTypeList,
    super.failure,
  });

  SifarisTypeStateImp copyWith({
    SifarisTypeStatus? status,
    AbsPaginationState<List<SifarisTypeModel>>? sifarisTypeList,
    FailureState? failure,
  }) {
    return SifarisTypeStateImp(
      status: status ?? this.status,
      sifarisTypeList: sifarisTypeList ?? this.sifarisTypeList,
      failure: failure ?? this.failure,
    );
  }
}

class SifarisTypeInitial extends SifarisTypeStateImp {
  SifarisTypeInitial()
      : super(
          status: SifarisTypeStatus.initial,
          sifarisTypeList: AbsPaginationState<List<SifarisTypeModel>>(
            data: [],
          ),
        );
}
