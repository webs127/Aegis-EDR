
enum EndpointStatus { critical, medium, secure, at_risk, compromised, offline }

extension EndpointStatusX on EndpointStatus {
  String toJson() {
    switch (this) {
      case EndpointStatus.secure:
        return 'secure';
      case EndpointStatus.at_risk:
        return 'at_risk';
      case EndpointStatus.offline:
        return 'offline';
      case EndpointStatus.compromised:
        return 'compromised';
      case EndpointStatus.critical:
        return 'critical';
      case EndpointStatus.medium:
        return 'medium';
    }
  }

  static EndpointStatus fromJson(String value) {
    switch (value) {
      case 'secure':
        return EndpointStatus.secure;
      case 'at_risk':
        return EndpointStatus.at_risk;
      case 'offline':
        return EndpointStatus.offline;
      case 'compromised':
        return EndpointStatus.compromised;
      case 'critical':
        return EndpointStatus.critical;
      case 'medium':
        return EndpointStatus.medium;
      default:
        throw ArgumentError('Unknown EndpointStatus: $value');
    }
  }
}
