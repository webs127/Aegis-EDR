class DeviceModel {
  final String id;
  final String username;
  final String emailAddress;
  final String deviceBrandName;
  final String organization;

  DeviceModel({
    required this.id,
    required this.username,
    required this.emailAddress,
    required this.deviceBrandName,
    required this.organization,
  });

  factory DeviceModel.fromJson(Map<String, dynamic> json) => DeviceModel(
    id: json['id'],
    username: json['name'],
    emailAddress: json['emailAddress'],
    deviceBrandName: json['deviceBrandName'],
    organization: json['organization'],
  );
}
