import 'package:endpointsaas/ui/mobile/auth/mobile_auth_controller.dart';
import 'package:endpointsaas/ui/mobile/auth/signin.dart';
import 'package:endpointsaas/ui/mobile/auth/signup.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MobileAuthScreen extends StatefulWidget {
  const MobileAuthScreen({super.key});

  @override
  State<MobileAuthScreen> createState() => _MobileAuthScreenState();
}

class _MobileAuthScreenState extends State<MobileAuthScreen> {
  @override
  Widget build(BuildContext context) {
    var signup = context.watch<MobileAuthController>().registerView;
    var device = context.watch<MobileAuthController>().device;
    return device == null
        ? signup
              ? MobileSignUpScreen()
              : MobileSignInScreen()
        : Scaffold();
  }
}
