import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/routing/navigation_service.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/common/abs/abs_normal_state.dart';
import 'package:gas_flutter/feature/e_sifarish/widget/payment_success_info_widget.dart';
import 'package:intl/intl.dart';

import '../../model/sifarish_payment_model.dart';
import '../../repo/sifarish_repo.dart';

part 'sifarish_check_payment_event.dart';
part 'sifarish_check_payment_state.dart';

class SifarishCheckPaymentBloc
    extends Bloc<SifarishCheckPaymentEvent, SifarishCheckPaymentStateImpl> {
  SifarishCheckPaymentBloc() : super(SifarishCheckPaymentInitial()) {
    on<SifarishCheckPaymentEvent>((event, emit) {});
    on<SifarishCheckPaymentResetEvent>((event, emit) => emit(
          SifarishCheckPaymentInitial(),
        ));
    on<SifarishCheckPaymentCheckEvent>(_sifarishCheckPayment);
    on<SifarishCheckPaymentVerifyEvent>(_sifarishVerifyPayment);
  }

  void _sifarishCheckPayment(SifarishCheckPaymentCheckEvent event,
      Emitter<SifarishCheckPaymentStateImpl> emit) async {
    DynamicFailure _resp = await SifarisRepoImpl().getSifarisPaymentCheck(
      appliedSifarishId: event.appliedSifarishId,
    );

    _resp.fold(
      (l) => emit(
        state.copyWith(
          paymentCheckState: state.paymentCheckState.copyWith(
            absNormalStatus: AbsNormalStatus.success,
            data: SifarishPaymentModel.fromJson(
              l.data['data'],
            ),
          ),
        ),
      ),
      (r) => emit(
        state.copyWith(
          paymentCheckState: state.paymentCheckState.copyWith(
            absNormalStatus: AbsNormalStatus.error,
          ),
        ),
      ),
    );
  }

  void _sifarishVerifyPayment(SifarishCheckPaymentVerifyEvent event,
      Emitter<SifarishCheckPaymentStateImpl> emit) async {
    emit(state.copyWith(
        paymentVerifyState: state.paymentVerifyState.copyWith(
      absNormalStatus: AbsNormalStatus.loading,
    )));
    DynamicFailure _resp = await SifarisRepoImpl().getSifarisPaymentVerify(
      appliedSifarishId: event.appliedSifarishId,
      refId: event.refId,
      transactionId: event.transactionId,
      amount: event.amount,
      eCode: event.eCode,
    );

    _resp.fold(
      (l) => emit(
        state.copyWith(
          paymentVerifyState: state.paymentVerifyState.copyWith(
            absNormalStatus: AbsNormalStatus.success,
            data: PaymentData(
              amount: event.amount,
              referenceId: event.refId,
              paymentMethod: event.eCode,
              paymentTime: DateFormat('yyyy-MM-dd HH:mm:ss').format(
                DateTime.now(),
              ),
            ),
          ),
        ),
      ),
      (r) => emit(
        state.copyWith(
            paymentVerifyState: state.paymentVerifyState.copyWith(
          absNormalStatus: AbsNormalStatus.error,
        )),
      ),
    );
  }
}
