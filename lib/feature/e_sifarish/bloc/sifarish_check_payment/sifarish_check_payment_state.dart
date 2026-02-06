// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'sifarish_check_payment_bloc.dart';

abstract class SifarishCheckPaymentState extends Equatable {
  const SifarishCheckPaymentState({
    required this.paymentCheckState,
    required this.paymentVerifyState,
  });
  final AbsNormalStateImpl<SifarishPaymentModel> paymentCheckState;
  final AbsNormalStateImpl<PaymentData> paymentVerifyState;
}

class SifarishCheckPaymentStateImpl extends SifarishCheckPaymentState {
  SifarishCheckPaymentStateImpl({
    required super.paymentCheckState,
    required super.paymentVerifyState,
  });

  SifarishCheckPaymentStateImpl copyWith({
    AbsNormalStateImpl<SifarishPaymentModel>? paymentCheckState,
    AbsNormalStateImpl<PaymentData>? paymentVerifyState,
  }) {
    return SifarishCheckPaymentStateImpl(
      paymentCheckState: paymentCheckState ?? this.paymentCheckState,
      paymentVerifyState: paymentVerifyState ?? this.paymentVerifyState,
    );
  }

  @override
  List<Object?> get props => [
        paymentCheckState,
        paymentVerifyState,
      ];
}

class SifarishCheckPaymentInitial extends SifarishCheckPaymentStateImpl {
  SifarishCheckPaymentInitial()
      : super(
          paymentCheckState: AbsNormalInitialState<SifarishPaymentModel>(),
          paymentVerifyState: AbsNormalInitialState<PaymentData>(),
        );
}
