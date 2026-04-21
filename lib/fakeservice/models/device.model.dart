
class DeviceInfo {
  final String? id;
  final String? deviceName;
  final String? userName;
  final String? email;
  final String? ipAddress;
  final String? deviceType;
  final String? osVersion;
  final String? status;
  final int? riskScore;

  DeviceInfo({
    required this.id,
    required this.deviceName,
    required this.userName,
    required this.email,
    required this.ipAddress,
    required this.deviceType,
    required this.osVersion,
    required this.status,
    required this.riskScore,
  });

  factory DeviceInfo.fromJson(Map<String, dynamic> json) => DeviceInfo(
    id: json['id'],
    deviceName: json['device_name'],
    ipAddress: json['ip_address'],
    email: json['emailAddress'],
    userName: json['username'],
    deviceType: json['device_type'],
    osVersion: json['os_version'].toString(),
    status: json['status'],
    riskScore: json['risk_score'],
  );
}

class Device {
  final List<DeviceInfo> deviceInfoList;

  Device({required this.deviceInfoList});

  factory Device.fromJson(Map<String, dynamic> json) {
    var data = json['devices'] as List<dynamic>;
    List<DeviceInfo> deviceInfoList = data
        .map((e) => DeviceInfo.fromJson(e))
        .toList();
    return Device(deviceInfoList: deviceInfoList);
  }
}
