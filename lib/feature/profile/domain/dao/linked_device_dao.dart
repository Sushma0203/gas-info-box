class LinkedDevicesDao {
  String? deviceId;
  String? deviceName;
  String? deviceType;
  String? os;
  String? browser;
  String? ipAddress;
  String? location;
  String? lastActiveAt;
  bool? isCurrentDevice;

  LinkedDevicesDao(
      {this.deviceId,
      this.deviceName,
      this.deviceType,
      this.os,
      this.browser,
      this.ipAddress,
      this.location,
      this.lastActiveAt,
      this.isCurrentDevice});

  LinkedDevicesDao.fromJson(Map<String, dynamic> json) {
    deviceId = json['deviceId'];
    deviceName = json['deviceName'];
    deviceType = json['deviceType'];
    os = json['os'];
    browser = json['browser'];
    ipAddress = json['ipAddress'];
    location = json['location'];
    lastActiveAt = json['lastActiveAt'];
    isCurrentDevice = json['isCurrentDevice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['deviceId'] = this.deviceId;
    data['deviceName'] = this.deviceName;
    data['deviceType'] = this.deviceType;
    data['os'] = this.os;
    data['browser'] = this.browser;
    data['ipAddress'] = this.ipAddress;
    data['location'] = this.location;
    data['lastActiveAt'] = this.lastActiveAt;
    data['isCurrentDevice'] = this.isCurrentDevice;
    return data;
  }
}
