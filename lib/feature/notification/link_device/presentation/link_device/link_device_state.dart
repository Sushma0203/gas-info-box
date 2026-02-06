part of 'link_device_bloc.dart';

abstract class LinkDeviceState extends Equatable {
  const LinkDeviceState();

  @override
  List<Object> get props => [];
}

class LinkDeviceInitialState extends LinkDeviceState {}

class LinkDeviceLoadingState extends LinkDeviceState {}

class LinkDeviceSuccessState extends LinkDeviceState {}

class LinkDeviceFailState extends LinkDeviceState {}
