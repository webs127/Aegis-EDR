import 'package:endpointsaas/ui/desktop/auth/auth_controller.dart';
import 'package:endpointsaas/ui/desktop/auth/signin.dart';
import 'package:endpointsaas/ui/desktop/auth/signup.dart';
import 'package:endpointsaas/ui/desktop/landing/landing.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DesktopAuthScreen extends StatefulWidget {
  const DesktopAuthScreen({super.key});

  @override
  State<DesktopAuthScreen> createState() => _DesktopAuthScreenState();
}

class _DesktopAuthScreenState extends State<DesktopAuthScreen> {
  @override
  Widget build(BuildContext context) {
    var signup = context.watch<AuthController>().registerView;
    var user = context.watch<AuthController>().user;
    var loginResponse = context.watch<AuthController>().loginResponse;
    print(user?.toJson());
    return user != null || loginResponse != null
        ? LandingScreen()
        : !signup
        ? SignupScreen()
        : SigninScreen();
  }
}
