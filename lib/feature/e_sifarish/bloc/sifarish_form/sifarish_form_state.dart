part of 'sifarish_form_bloc.dart';

enum SifarishFormStatus {
  initial,
  loading,
  success,
  failure,
}

@immutable
abstract class SifarishFormState extends Equatable {
  final SifarishFormStatus status;
  final FailureState? failure;
  final FormData data;

  SifarishFormState({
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

class SifarishFormStateImp extends SifarishFormState {
  SifarishFormStateImp(
      {required super.status, super.failure, required super.data});

  SifarishFormStateImp copyWith({
    SifarishFormStatus? status,
    FailureState? failure,
    FormData? data,
  }) {
    return SifarishFormStateImp(
      status: status ?? this.status,
      data: data ?? this.data,
      failure: failure ?? this.failure,
    );
  }
}

class SifarishFormInitial extends SifarishFormStateImp {
  SifarishFormInitial()
      : super(
          status: SifarishFormStatus.initial,
          data: FormData(),
        );
}
