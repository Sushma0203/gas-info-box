import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/notification/link_device/data/repo/link_device_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

@lazySingleton
class SetupFcmCubit extends BaseCubit<AbsNormalState> {
  SetupFcmCubit() : super(initialState());

  void setUpFcm({
    required String fcmId,
    required void Function() onSuccessCallback,
  }) async {
    emit(refreshState(null));

    AbsNormalState updatedState = await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<LinkDeviceRepo>().setupFcm(fcm: fcmId),
      onSuccess: (v) {
        onSuccessCallback();
      },
      onFailure: (FailureState r) {},
    );
  }
}
