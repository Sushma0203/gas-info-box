import 'package:dio/dio.dart';
import 'package:gas_flutter/core/di/di_injectable.dart';
import 'package:gas_flutter/core/network/base_api_request.dart';
import 'package:gas_flutter/core/type_def/app_type_def.dart';
import 'package:gas_flutter/feature/notification/link_device/domain/device_info_model.dart';
import 'package:gas_flutter/feature/notification/link_device/service/device_info_service.dart';
import 'package:injectable/injectable.dart';
import 'package:network_service/network/constant/enums.dart';

abstract class LinkDeviceRepo {
  FutureDynamicFailure setupFcm({required String fcm});

  FutureDynamicFailure linkDevice({required String fcm});
  FutureDynamicFailure fetchLinkedDevices();
  FutureDynamicFailure removeDevice(String deviceId);
}

@LazySingleton(as: LinkDeviceRepo)
class LinkDeviceRepoImpl extends LinkDeviceRepo {
  final String _linkDevice = '/linked-devices/link';
  final String _setUpFcm = '/linked-devices/setupFcm';
  final String _fetchDevices = '/linked-devices/fetch';

  @override
  FutureDynamicFailure setupFcm({required dynamic fcm}) async {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _setUpFcm,
      apiMethods: ApiMethods.post,
      body: {
        'fcm_token': fcm,
      },
    );
  }

  @override
  FutureDynamicFailure linkDevice({required dynamic fcm}) async {
    DeviceInfoModel? deviceInfo =
        await DeviceInfoServices.getCurrentDeviceInfo();

    return getIt<BaseApiRequest>().getResponse(
      endPoint: _linkDevice,
      apiMethods: ApiMethods.post,
      body: {
        'appName': deviceInfo!.appName,
        'buildSignature': deviceInfo.buildSignature,
        'packageName': deviceInfo.packageName,
        'installerStore': deviceInfo.installerStore,
        'fingerprint': deviceInfo.fingerPrint,
        'deviceName': deviceInfo.deviceName,
        'version': deviceInfo.appVersion,
        'os': deviceInfo.os,
        'model': deviceInfo.model,
        'browser': deviceInfo.os,
        'is_mobile': 1,
        'fcm_id': fcm,
        'deviceVendorId': deviceInfo.deviceVendorId,
        'hardware': deviceInfo.hardware,
        'isPhysicalDevice': deviceInfo.isPhysicalDevice,
        'sdkReleaseLevel': deviceInfo.sdkReleaseLevel,
        'sdkReleaseVersion': deviceInfo.sdkReleaseVersion,
        'systemOsName': deviceInfo.systemOsName,
        'systemOsVersion': deviceInfo.systemOsVersion,
      },
    );
  }

  @override
  FutureDynamicFailure fetchLinkedDevices() {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: _fetchDevices,
      apiMethods: ApiMethods.get,
    );
  }

  @override
  FutureDynamicFailure removeDevice(String deviceId) {
    return getIt<BaseApiRequest>().getResponse(
      endPoint: '/linked-devices/remove',
      apiMethods: ApiMethods.delete,
      body: {
        'deviceId': deviceId,
      },
    );
  }
}
