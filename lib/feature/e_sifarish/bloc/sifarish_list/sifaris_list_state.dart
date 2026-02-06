part of 'sifaris_list_bloc.dart';

enum SifariStatus {
  initial,
  loading,
  success,
  failure,
}

abstract class SifarisListState extends Equatable {
  final SifariStatus status;
  final List<MySifarisListModel> sifarishList;
  final FailureState? failure;

  const SifarisListState({
    required this.status,
    required this.sifarishList,
    required this.failure,
  });

  @override
  List<Object?> get props => [
        status,
        sifarishList,
        failure,
      ];
}

class SifarisListStateImp extends SifarisListState {
  SifarisListStateImp(
      {required super.status, required super.sifarishList, super.failure});

  SifarisListStateImp copyWith({
    List<MySifarisListModel>? sifarishList,
    SifariStatus? status,
    FailureState? failure,
  }) {
    return SifarisListStateImp(
      status: status ?? this.status,
      failure: failure ?? this.failure,
      sifarishList: sifarishList ?? this.sifarishList,
    );
  }
}

class SifarisListInitial extends SifarisListStateImp {
  SifarisListInitial()
      : super(
          status: SifariStatus.initial,
          sifarishList: [],
        );
}
