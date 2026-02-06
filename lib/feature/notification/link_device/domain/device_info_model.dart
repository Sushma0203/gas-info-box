class DeviceInfoModel {
  String model;
  String os;
  String fingerPrint;
  String deviceName;
  String appVersion;
  String fcmId;
  String deviceVersion;

  // ============= Required for security purpose =============
  String installerStore;
  String packageName;
  String appName;
  String buildSignature;

  // ============= End Required for security purpose =============

  bool isPhysicalDevice;
  String deviceVendorId;
  String systemOsName;
  String systemOsVersion;
  String hardware;
  String sdkReleaseLevel;
  String sdkReleaseVersion;

  DeviceInfoModel({
    required this.model,
    required this.os,
    required this.fingerPrint,
    required this.deviceName,
    required this.appVersion,
    required this.fcmId,
    required this.deviceVersion,
    required this.installerStore,
    required this.packageName,
    required this.appName,
    required this.buildSignature,
    required this.deviceVendorId,
    required this.hardware,
    required this.isPhysicalDevice,
    required this.sdkReleaseLevel,
    required this.sdkReleaseVersion,
    required this.systemOsName,
    required this.systemOsVersion,
  });

  Map<String, dynamic> toJson() {
    return {
      'fingerprint': fingerPrint,
      'os': os,
      'is_mobile': true,
      'browser': null,
      'device_name': deviceName,
      'fcm_id': fcmId,
      'deviceVersion': deviceVersion,
      'installerStore': installerStore,
      'packageName': packageName,
      'appName': appName,
      'buildSignature': buildSignature,
      'deviceVendorId': deviceVendorId,
      'hardware': hardware,
      'isPhysicalDevice': isPhysicalDevice,
      'sdkReleaseLevel': sdkReleaseLevel,
      'sdkReleaseVersion': sdkReleaseVersion,
      'systemOsName': systemOsName,
      'systemOsVersion': systemOsVersion,
    };
  }
}
