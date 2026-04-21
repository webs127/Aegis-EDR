enum LiveMonitoringStatus { high, low, medium, info }

extension LiveMonitoringStatusX on LiveMonitoringStatus {
  String toJson() {
    switch (this) {
      case LiveMonitoringStatus.high:
        return 'High';
      case LiveMonitoringStatus.low:
        return 'Low';
      case LiveMonitoringStatus.medium:
        return 'Medium';
      case LiveMonitoringStatus.info:
        return 'Info';
    }
  }

  static LiveMonitoringStatus fromJson(String value) {
    switch (value) {
      case 'High':
        return LiveMonitoringStatus.high;
      case 'Low':
        return LiveMonitoringStatus.low;
      case 'Info':
        return LiveMonitoringStatus.info;
      case 'Medium':
        return LiveMonitoringStatus.medium;
      default:
        throw ArgumentError('Unknown LiveMonitoringStatus: $value');
    }
  }
}
