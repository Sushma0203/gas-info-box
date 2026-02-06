import 'package:gas_flutter/core/abs_state/abs_normal_state.dart';
import 'package:gas_flutter/core/app_template/utils/app_toast.dart';
import 'package:gas_flutter/core/base_bloc/base_bloc.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/feature/notification/link_device/data/repo/link_device_repo.dart';
import 'package:gas_flutter/feature/profile/domain/dao/linked_device_dao.dart';
import 'package:network_service/network/failure_state.dart';

class LinkedDeviceCubit
    extends BaseCubit<AbsNormalState<List<LinkedDevicesDao>>> {
  LinkedDeviceCubit() : super(initialState());

  void resetState() => emit(initialState<List<LinkedDevicesDao>>());

  void linkedDevice() async {
    emit(refreshState(null));
    AbsNormalState<List<LinkedDevicesDao>> updatedState = await callApiForList(
      absNormalState: state,
      apiCall: () => getIt<LinkDeviceRepo>().fetchLinkedDevices(),
      fromJson: LinkedDevicesDao.fromJson,
      onSuccess: () {},
      onFailure: (FailureState r) {},
    );

    emit(updatedState);
  }

  void removeDevice(String deviceId) async {
    emit(refreshState(null));
    AbsNormalState<List<LinkedDevicesDao>> updatedState =
        await callApiForSuccess(
      absNormalState: state,
      apiCall: () => getIt<LinkDeviceRepo>().removeDevice(deviceId),
      onSuccess: (val) {
        linkedDevice();
      },
      onFailure: (FailureState r) {
        showErrorToast(message: r.message ?? 'Failed to remove device');
      },
    );

    emit(updatedState);
  }
}
