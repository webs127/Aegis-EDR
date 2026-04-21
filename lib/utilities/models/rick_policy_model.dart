import 'package:endpointsaas/extensions/rick_policies_extension.dart';

class PolicyName {
  final String name;
  final String description;

  PolicyName({required this.name, required this.description});

  PolicyName copyWith({String? name, String? description}) {
    return PolicyName(
      name: name ?? this.name,
      description: description ?? this.description,
    );
  }

  factory PolicyName.fromJson(Map<String, dynamic> json) {
    return PolicyName(name: json['name'], description: json['description']);
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'description': description};
  }
}

class PolicyData {
  final PolicyName policyName;
  final String scope;
  final EnforcementMode enforcementMode;
  final String lastUpdated;
  bool status;

  /// User-selected action (default = none)
  final PolicyAction selectedAction;

  PolicyData({
    required this.policyName,
    required this.scope,
    required this.enforcementMode,
    required this.lastUpdated,
    required this.status,
    this.selectedAction = PolicyAction.none,
  });

  /// 🔁 copyWith
  PolicyData copyWith({
    PolicyName? policyName,
    String? scope,
    EnforcementMode? enforcementMode,
    String? lastUpdated,
    bool? status,
    PolicyAction? selectedAction,
  }) {
    return PolicyData(
      policyName: policyName ?? this.policyName,
      scope: scope ?? this.scope,
      enforcementMode: enforcementMode ?? this.enforcementMode,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      status: status ?? this.status,
      selectedAction: selectedAction ?? this.selectedAction,
    );
  }

  factory PolicyData.fromJson(Map<String, dynamic> json) {
    return PolicyData(
      policyName: PolicyName.fromJson(json['policyName']),
      scope: json['scope'],
      enforcementMode: EnforcementModeX.fromJson(json['enforcementMode']),
      lastUpdated: json['lastUpdated'],
      status: json['status'],
      selectedAction: PolicyActionX.fromJson(json['selectedAction']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'policyName': policyName.toJson(),
      'scope': scope,
      'enforcementMode': enforcementMode.toJson(),
      'lastUpdated': lastUpdated,
      'status': status,
      'selectedAction': selectedAction.toJson(),
    };
  }
}

class PolicyModel {
  final List<dynamic> headers;
  final List<PolicyData> policyData;

  PolicyModel({required this.headers, required this.policyData});

  factory PolicyModel.fromJson(Map<String, dynamic> json)  {
    List<dynamic> raw = json['data'] as List;
    List<PolicyData> policyData = raw.map((e) => PolicyData.fromJson(e)).toList();
    return PolicyModel(
    headers: json['headers'],
    policyData: policyData,
  );
  }
}
