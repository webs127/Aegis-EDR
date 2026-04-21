import 'package:endpointsaas/ui/desktop/dashboard/dashboard.dart';
import 'package:endpointsaas/ui/desktop/devices/devices.dart';
import 'package:endpointsaas/ui/desktop/live%20monitoring/livemonitoring.dart';
import 'package:endpointsaas/ui/desktop/policies/policies.dart';
import 'package:endpointsaas/ui/desktop/settings/settings.dart';
import 'package:endpointsaas/ui/desktop/users/users.dart';
import 'package:flutter/material.dart';

class LandingController with ChangeNotifier {
  final List<Widget> _views = [
    DashboardSCreen(),
    LivemonitoringScreen(),
    DevicesScreen(),
    UsersScreen(),
    PoliciesScreen(),
    SettingsScreen()
  ];

  Widget get view => _views[currentIndex];
  
  int currentIndex = 0;

  onChanged(int value) {
    currentIndex = value;
    notifyListeners();
  }
}