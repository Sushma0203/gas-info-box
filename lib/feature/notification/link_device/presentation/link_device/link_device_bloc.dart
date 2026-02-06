import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/notification/link_device/data/repo/link_device_repo.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/failure_state.dart';

part 'link_device_event.dart';

part 'link_device_state.dart';

@lazySingleton
class LinkDeviceBloc extends Bloc<LinkDeviceEvent, LinkDeviceState> {
  LinkDeviceBloc() : super(LinkDeviceInitialState()) {
    on<LinkDeviceEvent>((event, emit) {});
    on<LinkDeviceLinkEvent>(_deviceLink);
  }

  void _deviceLink(
      LinkDeviceLinkEvent event, Emitter<LinkDeviceState> emit) async {
    emit(LinkDeviceLoadingState());
    Either<dynamic, FailureState> responseData =
        await getIt<LinkDeviceRepo>().linkDevice(fcm: event.fcm);
    responseData.fold(
      (l) {
        emit(
          LinkDeviceSuccessState(),
        );
        event.onSuccessCallback();
      },
      (r) => emit(
        LinkDeviceFailState(),
      ),
    );
  }
}
