enum PolicyAction {
  none,
  edit,
  delete,
}
extension PolicyActionX on PolicyAction {
  String toJson() => name;

  static PolicyAction fromJson(String? value) {
    return PolicyAction.values.firstWhere(
      (e) => e.name == value,
      orElse: () => PolicyAction.none,
    );
  }
}
enum PolicyStatus {
  active,
  deactivated,
}
extension PolicyStatusX on PolicyStatus {
  String toJson() => name;

  static PolicyStatus fromJson(String? value) {
    return PolicyStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => PolicyStatus.deactivated,
    );
  }
}
enum EnforcementMode {
  blockAndAlert,
  strictBlock,
  monitorOnly,
  standard,
  suspended,
}
extension EnforcementModeX on EnforcementMode {
  String toJson() {
    switch (this) {
      case EnforcementMode.blockAndAlert:
        return 'Block & Alert';
      case EnforcementMode.strictBlock:
        return 'Strict Block';
      case EnforcementMode.monitorOnly:
        return 'Monitor Only';
      case EnforcementMode.standard:
        return 'Standard';
      case EnforcementMode.suspended:
        return 'Suspended';
    }
  }

  static EnforcementMode fromJson(String value) {
    switch (value) {
      case 'Block & Alert':
        return EnforcementMode.blockAndAlert;
      case 'Strict Block':
        return EnforcementMode.strictBlock;
      case 'Monitor Only':
        return EnforcementMode.monitorOnly;
      case 'Standard':
        return EnforcementMode.standard;
      case 'Suspended':
        return EnforcementMode.suspended;
      default:
        throw ArgumentError('Unknown EnforcementMode: $value');
    }
  }
}
