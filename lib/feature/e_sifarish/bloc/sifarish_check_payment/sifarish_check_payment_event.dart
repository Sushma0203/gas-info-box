// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'sifarish_check_payment_bloc.dart';

abstract class SifarishCheckPaymentEvent {}

class SifarishCheckPaymentCheckEvent extends SifarishCheckPaymentEvent {
  final String appliedSifarishId;
  final int wardNo;
  SifarishCheckPaymentCheckEvent({
    required this.appliedSifarishId,
    required this.wardNo,
  });
}

class SifarishCheckPaymentVerifyEvent extends SifarishCheckPaymentEvent {
  final String appliedSifarishId;
  final String refId;
  final String transactionId;
  final String amount;
  final String eCode;
  SifarishCheckPaymentVerifyEvent({
    required this.appliedSifarishId,
    required this.refId,
    required this.transactionId,
    required this.amount,
    required this.eCode,
  });
}

class SifarishCheckPaymentResetEvent extends SifarishCheckPaymentEvent {}
