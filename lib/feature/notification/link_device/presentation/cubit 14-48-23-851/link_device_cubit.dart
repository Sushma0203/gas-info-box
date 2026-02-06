import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'link_device_state.dart';

class LinkDeviceCubit extends Cubit<LinkDeviceState> {
  LinkDeviceCubit() : super(LinkDeviceInitial());
}
