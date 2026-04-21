import 'package:endpointsaas/extensions/endpoint_status_extension.dart';

class EndpointData {
  final String deviceName;
  final String userEmail;
  final String platform;
  final int riskscore;
  final EndpointStatus endpointStatus;

  EndpointData({
    required this.deviceName,
    required this.userEmail,
    required this.platform,
    required this.riskscore,
    required this.endpointStatus,
  });

  factory EndpointData.fromJson(Map<String, dynamic> json) {
    return EndpointData(
      deviceName: json['deviceName'] as String,
      userEmail: json['userEmail'] as String,
      platform: json['platform'] as String,
      riskscore: json['riskscore'] as int,
      endpointStatus: EndpointStatusX.fromJson(
        json['endpointStatus'] as String,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deviceName': deviceName,
      'userEmail': userEmail,
      'platform': platform,
      'riskscore': riskscore,
      'endpointStatus': endpointStatus.toJson(),
    };
  }
}

class EndpointModel {
  List<EndpointData> endpointData;

  EndpointModel({required this.endpointData});

  factory EndpointModel.fromJson(List data) {
    List<EndpointData> endpointData = data
        .map((element) => EndpointData.fromJson(element))
        .toList();
    return EndpointModel(endpointData: endpointData);
  }
}
