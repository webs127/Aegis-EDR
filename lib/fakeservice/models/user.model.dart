import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ResgistrationResponse {
  final String? id;
  final String? username;
  final String? emailAddress;
  final String? organization;
  final String? role;
  final String? mfastatus;

  ResgistrationResponse({
    required this.username,
    required this.emailAddress,
    required this.organization,
    required this.id,
    required this.role,
    required this.mfastatus,
  });

  factory ResgistrationResponse.fromJson(Map<String, dynamic> json) => ResgistrationResponse(
    username: json['fullname'],
    emailAddress: json['email'],
    organization: json['organization'],
    id: json['id'],
    role: json['role'],
    mfastatus: json['MFAStatus'],
  );

  String toJson() =>
      """
username: $username,
emailAddress: $emailAddress,
organization: $organization,
id: $id,
role: $role,
mfastatus: $mfastatus,
""";
}


class UserModel {
  final String? id;
  final String? username;
  final String? emailAddress;
  final String? organization;
  final String? role;
  final String? status;

  UserModel({
    required this.username,
    required this.emailAddress,
    required this.organization,
    required this.id,
    required this.role,
    required this.status
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    username: json['fullname'],
    emailAddress: json['email'],
    organization: json['organization_id'],
    id: json['id'],
    role: json['role'],
    status: json['status'],
  );

  String toJson() =>
      """
username: $username,
emailAddress: $emailAddress,
organization: $organization,
id: $id,
role: $role,
status: $status,
""";
}

class UserObject {
  final List<UserModel> users;

  UserObject({required this.users});

  factory UserObject.fromJson(Map<String, dynamic> json) {
    var data = json['users'] as List<dynamic>;
    List<UserModel> users = data.map((e) => UserModel.fromJson(e)).toList();
    return UserObject(users: users);
  }
}

// {
//     "user": {
//         "id": "1eea9757-531c-4825-a2a9-68422cc04507",
//         "fullname": "Raymond Reddinton",
//         "email": "raymondred@secure.io.com",
//         "password_hash": "$2b$10$INmX7RzzGVeLEKg76g8N..Cggoj5VXDj0lG7Wl86Ef8ksLNtPNjFq",
//         "role": "admin",
//         "organization_id": "40f9dda1-812d-4aa6-8f46-fab26b9f142e",
//         "created_at": "2026-02-18T15:14:32.000Z"
//     }
// }

class LoginResponse {
  final String id;
  final String orgId;
  final String fullname;
  final String emailAddress;
  final String role;
  final String token;

  LoginResponse({
    required this.id,
    required this.orgId,
    required this.fullname,
    required this.emailAddress,
    required this.role,
    required this.token
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> user = json['user'];
    print(user);
    return LoginResponse(
      id: user['id'],
      fullname: user['fullname'],
      emailAddress: user['email'],
      role: user['role'],
      orgId: user['organization_id'],
      token: json['token']
    );
  }
}
