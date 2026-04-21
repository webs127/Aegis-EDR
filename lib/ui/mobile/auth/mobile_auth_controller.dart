import 'package:endpointsaas/fakeservice/models/device.model.dart';
import 'package:endpointsaas/fakeservice/service.dart';
import 'package:endpointsaas/utilities/platform_checker.dart';
import 'package:endpointsaas/utilities/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:get_ip_address/get_ip_address.dart';

class MobileAuthController with ChangeNotifier {
  final AppService _appService = AppService();
  bool registerView = true;
  DeviceInfo? device;
  bool isLoading = false;
  late final TextEditingController username;
  late final TextEditingController emailAddress;
  late final TextEditingController deviceName;
  late final TextEditingController organization;
  late final TextEditingController password;
  late final TextEditingController otp;
  GlobalKey<FormState> signupKey = GlobalKey<FormState>();
  GlobalKey<FormState> signinKey = GlobalKey<FormState>();
  String platform = "";
  final IpAddress _ipAddress = IpAddress();

  String getPlatform() {
    if (PlatformHelper.isDesktop) {
      return "Desktop";
    }
    if (PlatformHelper.isIOS) {
      return "Ios";
    }
    if (PlatformHelper.isMacOS) {
      return "Mac";
    }
    if (PlatformHelper.isWindows) {
      return "Windows";
    }
    if (PlatformHelper.isLinux) {
      return "Linux";
    } else {
      return "Android";
    }
  }

  MobileAuthController() {
    username = TextEditingController();
    password = TextEditingController();
    deviceName = TextEditingController();
    emailAddress = TextEditingController();
    otp = TextEditingController();
  }

  registerNewDevice() async {
    try {
      isLoading = true;
      notifyListeners();
      print("Started device registration");
      // NOTE: If you're running the backend on your development machine and
      // testing on an Android emulator, replace `localhost` with `10.0.2.2`
      // (Android emulator) or your machine's LAN IP for physical devices.
      final endpoint = 'http://192.168.0.179:5500/api/v1/device-enroll';
      device = await _appService.post<DeviceInfo>(endpoint, {
        "deviceName": deviceName.text,
        "emailAddress": emailAddress.text,
        "username": username.text,
        "deviceType": getPlatform(),
        "ipAddress": await _ipAddress.getIpAddress(),
        "os": "23",
        "riskScore": "40",
      }, fromJson: DeviceInfo.fromJson,
      headers: {'Content-Type': 'application/json'},
      );
      print("device: $device");
    } catch (e, st) {
      print('registerNewDevice error: $e');
      print(st);
      await showErrorDialog('Registration Error', e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  changeView() {
    registerView = !registerView;
    // Create fresh keys when switching views to avoid GlobalKey conflicts
    signupKey = GlobalKey<FormState>();
    signinKey = GlobalKey<FormState>();
    notifyListeners();
  }
}
