import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:gas_flutter/feature/notification/link_device/domain/device_info_model.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:unique_identifier/unique_identifier.dart';

/// Services [DeviceInfoServices] : Give information about device name, device version, app version with build no. etc.
class DeviceInfoServices {
  static Future<DeviceInfoModel?> getCurrentDeviceInfo() async {
    DeviceInfoModel? deviceInfoModel = await DeviceInfoServices.getDeviceInfo();
    deviceInfoModel.fingerPrint = deviceInfoModel.fingerPrint;
    return deviceInfoModel;
  }

  static Future<DeviceInfoModel> getDeviceInfo() async {
    DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    DeviceInfoModel deviceInfo = DeviceInfoModel(
      model: '',
      os: '',
      fingerPrint: '',
      deviceName: '',
      appVersion: '',
      fcmId: '',
      deviceVersion: '',
      installerStore: '',
      packageName: '',
      appName: '',
      buildSignature: '',
      deviceVendorId: '',
      hardware: '',
      isPhysicalDevice: true,
      sdkReleaseLevel: '',
      sdkReleaseVersion: '',
      systemOsName: '',
      systemOsVersion: '',
    );
    deviceInfo.installerStore = packageInfo.installerStore ?? '';
    deviceInfo.packageName = packageInfo.packageName;
    deviceInfo.appName = packageInfo.appName;
    deviceInfo.buildSignature = packageInfo.buildSignature;
    if (Platform.isAndroid) {
      String? identifier = await UniqueIdentifier.serial;
      final androidInfo = await deviceInfoPlugin.androidInfo;

      deviceInfo.model = androidInfo.model;
      deviceInfo.os = 'android';
      // deviceInfo.fingerPrint = androidInfo.androidId ?? '';
      deviceInfo.fingerPrint = identifier!; //androidInfo.fingerprint;
      deviceInfo.deviceName = androidInfo.device;
      deviceInfo.deviceVersion = androidInfo.version.release;

      deviceInfo.deviceVendorId = androidInfo.id;
      deviceInfo.hardware = androidInfo.hardware;
      deviceInfo.isPhysicalDevice = androidInfo.isPhysicalDevice;
      deviceInfo.sdkReleaseLevel = androidInfo.version.release;
      deviceInfo.sdkReleaseVersion = androidInfo.version.sdkInt.toString();
      deviceInfo.systemOsName = androidInfo.version.baseOS ?? '';
      deviceInfo.systemOsVersion = androidInfo.version.release;
    } else {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      deviceInfo.model = iosInfo.model;
      deviceInfo.os = 'ios';
      deviceInfo.fingerPrint = iosInfo.identifierForVendor ?? '';
      deviceInfo.deviceName = iosInfo.name;
      deviceInfo.deviceVersion = iosInfo.systemVersion;

      deviceInfo.deviceVendorId = iosInfo.identifierForVendor ?? '';
      deviceInfo.hardware = iosInfo.utsname.machine;
      deviceInfo.isPhysicalDevice = iosInfo.isPhysicalDevice;
      deviceInfo.sdkReleaseLevel = iosInfo.utsname.release;
      deviceInfo.sdkReleaseVersion = iosInfo.utsname.version;
      deviceInfo.systemOsName = iosInfo.systemName;
      deviceInfo.systemOsVersion = iosInfo.systemVersion;
    }
    deviceInfo.appVersion = '${packageInfo.version} ${packageInfo.buildNumber}';
    return deviceInfo;
  }

  static Future<String> getDeviceUniqueId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor ?? ''; // unique ID on iOS
    } else {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      // return androidDeviceInfo.androidId ?? ''; // unique ID on Android
      return androidDeviceInfo.fingerprint; // unique ID on Android
    }
  }
}
