import 'package:endpointsaas/ui/desktop/auth/auth.dart';
import 'package:endpointsaas/ui/mobile/auth/auth.dart';
import 'package:flutter/material.dart';
import 'platform_checker.dart';

class PlatformAdaptiveHome extends StatelessWidget {
  const PlatformAdaptiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    if (PlatformHelper.isWeb) {
      return Scaffold();
    } else if (PlatformHelper.isDesktop) {
      return DesktopAuthScreen();
    } else {
      return MobileAuthScreen();
    }
  }
}
