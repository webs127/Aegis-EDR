import 'dart:async';
import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/fakeservice/models/device.model.dart';
import 'package:endpointsaas/fakeservice/service.dart';
import 'package:endpointsaas/utilities/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class DevicesViewModel with ChangeNotifier {
  final AppService _appService = AppService();
  final _storage = FlutterSecureStorage();
  String? token = '';

  Device? devices;
  bool isLoading = false;

  Timer? _timer;

  DevicesViewModel() {
    _initialize();
    //startAutoRefresh();
  }

  Future<void> _initialize() async {
    await getToken();
    await getAllDevices();
  }

  int length = 0;
  List<bool> checkboxes = [];
  bool selectAllDevices = false;

  getToken() async {
    // try reading persisted token from secure storage
    token = await _storage.read(key: 'auth_token');
    print('devices token read from storage: $token');
    notifyListeners();
  }

  Future<void> getAllDevices() async {
    try {
      print("token before request: $token");
      final endpoint = "http://localhost:5500/api/v1/devices";
      print('Fetching devices from: $endpoint');
      print('Authorization header: Bearer ${token?.substring(0, 20)}...');
      isLoading = true;
      notifyListeners();
      devices = await _appService.get<Device>(
        endpoint,
        fromJson: Device.fromJson,
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token",
        },
      );

      print('Devices loaded: ${devices?.deviceInfoList.length ?? 0} devices');

      length = devices!.deviceInfoList.length;
      checkboxes = List.generate(length, (e) => false);
      isLoading = false;
      notifyListeners();
    } catch (e, st) {
      print('getAllDevices error: $e');
      print('Stack trace: $st');
      isLoading = false;
      notifyListeners();
      await showErrorDialog('Devices Error', e.toString());
    }
  }

  void startAutoRefresh() {
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => getAllDevices(),
    );
  }

  void stopAutoRefresh() {
    _timer?.cancel();
  }

  void refreshDevices() => getAllDevices();
  IconData? icon;
  IconData setDeviceType(String deviceType) {
    switch (deviceType) {
      case "Laptop":
        return Icons.laptop;
      default:
        return Icons.phone;
    }
  }

  Color setRiskScore(int riskScore) {
    if (riskScore <= 25) {
      return ColorManager.green;
    }
    if (riskScore >= 26 || riskScore <= 50) {
      return Colors.yellow;
    }
    if (riskScore >= 51 || riskScore <= 74) {
      return Colors.orange;
    } else {
      return ColorManager.red;
    }
  }

  Color setStatusColor(String status) {
    switch (status) {
      case "offline":
        return ColorManager.grey;
      case "scanning":
        return ColorManager.yellow;
      case "quarantined":
        return ColorManager.red;
      default:
        return ColorManager.green;
    }
  }

  onCheckBoxChanged(bool value, int index) {
    checkboxes[index] = value;
    notifyListeners();
  }

  onSelectAllDevices(bool value) {
    selectAllDevices = value;
    if (selectAllDevices == false) {
      checkboxes = List.generate(length, (e) => selectAllDevices);
    }
    if (selectAllDevices == true) {
      checkboxes = List.generate(length, (e) => selectAllDevices);
    }
    notifyListeners();
  }


}
