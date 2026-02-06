part of 'link_device_bloc.dart';

abstract class LinkDeviceEvent extends Equatable {
  const LinkDeviceEvent();

  @override
  List<Object> get props => [];
}

class LinkDeviceLinkEvent extends LinkDeviceEvent {
  final String fcm;
  final void Function() onSuccessCallback;

  const LinkDeviceLinkEvent({
    required this.fcm,
    required this.onSuccessCallback,
    required void Function() triggerFcmSetupSuccess,
  });
}
