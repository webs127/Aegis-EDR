import 'package:endpointsaas/extensions/livemonitoring_status_extension.dart';

class LivemonitoringData {
  final LiveMonitoringStatus severity;
  final String deviceName;
  final String eventType;
  final String actionTaken;
  final String timestamp;

  LivemonitoringData({
    required this.severity,
    required this.deviceName,
    required this.eventType,
    required this.actionTaken,
    required this.timestamp,
  });

  factory LivemonitoringData.fromJson(Map<String, dynamic> json) {
    return LivemonitoringData(
      deviceName: json['Device Name'] as String,
      severity: LiveMonitoringStatusX.fromJson(json['Severity'] as String),
      timestamp: json['Timestamp'] as String,
      actionTaken: json['Action Taken'] as String,
      eventType: json['Event Type'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deviceName': deviceName,
      'timestamp': timestamp,
      'actionTaken': actionTaken,
      'eventType': eventType,
      'severity': severity.toJson(),
    };
  }
}

class LivemonitoringModel {
  List<LivemonitoringData> livemonitoringData;

  LivemonitoringModel({required this.livemonitoringData});

  factory LivemonitoringModel.fromJson(List data) {
    List<LivemonitoringData> livemonitoringData = data
        .map((element) => LivemonitoringData.fromJson(element))
        .toList();
    return LivemonitoringModel(livemonitoringData: livemonitoringData);
  }
}

// {
//   "activeThreats": 40,
//   "onlineAgents": 1284,
//   "eventsPerMinutes": 5,
//   "avgRiskScore": 95,
//   "highRiskEndpoints": [
//     {
//       "severity": "Low",
//       "timestamp": "2026-01-12T07:16:56Z",
//       "deviceName": "DESKTOP-AX91",
//       "eventType": "Login Success",
//       "action": "Allowed"
//     },
//     {
//       "severity": "Medium",
//       "timestamp": "2026-01-12T07:19:56Z",
//       "deviceName": "MACKBOOK-PRO-01",
//       "eventType": "Suspicious Login",
//       "action": "Monitored"
//     },
//     {
//       "severity": "High",
//       "timestamp": "2026-01-12T07:27:56Z",
//       "deviceName": "LINUX-SERVER-22",
//       "eventType": "Malware Detected",
//       "action": "Quarantined"
//     },
//     {
//       "severity": "Low",
//       "timestamp": "2026-01-12T07:35:56Z",
//       "deviceName": "PIXEL-6",
//       "eventType": "App Installed",
//       "action": "Allowed"
//     },
//     {
//       "severity": "High",
//       "timestamp": "2026-01-12T07:43:56Z",
//       "deviceName": "DESKTOP-QW12",
//       "eventType": "Unauthorized Access",
//       "action": "Blocked"
//     }
//   ]
// }

class LiveMonitoringStats {
  final int activeThreats;
  final int onlineAgents;
  final int eventsPerMinutes;
  final int avgRiskScore;
  final List<HighRiskEndpoint> highRiskEndpoints;

  LiveMonitoringStats({
    required this.activeThreats,
    required this.onlineAgents,
    required this.eventsPerMinutes,
    required this.avgRiskScore,
    required this.highRiskEndpoints,
  });

  factory LiveMonitoringStats.fromJson(Map<String, dynamic> json) {
    var data = json['highRiskEndpoints'] as List<dynamic>;
    List<HighRiskEndpoint> highRiskEndpoints = data
        .map((e) => HighRiskEndpoint.fromJson(e))
        .toList();
    return LiveMonitoringStats(
      activeThreats: json['activeThreats'],
      onlineAgents: json['onlineAgents'],
      eventsPerMinutes: json['eventsPerMinutes'],
      avgRiskScore: json['avgRiskScore'],
      highRiskEndpoints: highRiskEndpoints,
    );
  }
}

//     {
//       "severity": "High",
//       "timestamp": "2026-01-12T07:43:56Z",
//       "deviceName": "DESKTOP-QW12",
//       "eventType": "Unauthorized Access",
//       "action": "Blocked"
//     }
class HighRiskEndpoint {
  final String severity;
  final String timestamp;
  final String deviceName;
  final String eventType;
  final String action;

  HighRiskEndpoint({
    required this.severity,
    required this.timestamp,
    required this.deviceName,
    required this.eventType,
    required this.action,
  });

  factory HighRiskEndpoint.fromJson(Map<String, dynamic> json) =>
      HighRiskEndpoint(
        severity: json['severity'],
        timestamp: json['timestamp'],
        deviceName: json['deviceName'],
        eventType: json['eventType'],
        action: json['action'],
      );
}
