import 'package:endpointsaas/fakeservice/models/user.model.dart';
import 'package:endpointsaas/fakeservice/service.dart';
import 'package:flutter/material.dart';

class UsersViewModel with ChangeNotifier {
  final AppService _appService = AppService();
  UserObject? user;
  bool isLoading = false;

  UsersViewModel() {
    getAllUsers();
  }

  Future getAllUsers() async {
    try {
      isLoading = true;
      notifyListeners();
      user = await _appService.get<UserObject>(
        'http://localhost:5500/api/v1/users',
        fromJson: UserObject.fromJson,
        headers: {'Content-Type': 'application/json',}
      );
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      throw Exception("Server Error: $e");
    }
  }

  refreshUsers() => getAllUsers();
}
