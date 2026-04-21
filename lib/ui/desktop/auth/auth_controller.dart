import 'package:endpointsaas/fakeservice/models/user.model.dart';
import 'package:endpointsaas/fakeservice/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:endpointsaas/utilities/dialogs.dart';
import 'package:endpointsaas/app/router/router.dart';
import 'package:go_router/go_router.dart';

class AuthController with ChangeNotifier {
  final AppService _appService = AppService();
  late final TextEditingController fullname;
  late final TextEditingController emailAddress;
  late final TextEditingController deviceBrandName;
  late final TextEditingController organization;
  late final TextEditingController password;
  late final TextEditingController otp;
  GlobalKey<FormState> signupKey = GlobalKey<FormState>();
  GlobalKey<FormState> signinKey = GlobalKey<FormState>();
  final _storage = FlutterSecureStorage();

  bool registerView = true;
  bool isLoading = false;
  bool isSigninLoading = false;
  bool isOTP = false;
  int? otpValue;
  ResgistrationResponse? user;
  LoginResponse? loginResponse;
  String? token = '';

  AuthController() {
    fullname = TextEditingController();
    password = TextEditingController();
    organization = TextEditingController();
    deviceBrandName = TextEditingController();
    emailAddress = TextEditingController();
    otp = TextEditingController();
    _initialize();
  }

   Future<void> _initialize() async {
    await getToken();
  }

    getToken() async {
    // try reading persisted token from secure storage
    token = await _storage.read(key: 'auth_token');
    print('devices token read from storage: $token');
    notifyListeners();
  }

  AuthController.starter();

  changeView() {
    registerView = !registerView;
    // Create fresh keys when switching views to avoid GlobalKey conflicts
    signupKey = GlobalKey<FormState>();
    signinKey = GlobalKey<FormState>();
    notifyListeners();
  }

  validateUserSignUpForm() {
    if (!signupKey.currentState!.validate()) {
      print("object");
    } else {
      signUpNewUser();
      print(user);
      print("Validated");
    }
  }

  validateUserSignInForm() {
    if (!signinKey.currentState!.validate()) {
      print("Not valid");
    } else {
      signInUser();
    }
  }

  signUpNewUser() async {
    try {
      isLoading = true;
      notifyListeners();
      user = await _appService.post<ResgistrationResponse>(
        "http://localhost:5500/api/v1/auth/register",
        {
          "name": fullname.text,
          "email": emailAddress.text,
          "password": password.text,
          "organization": organization.text,
        },
        headers: {'Content-Type': 'application/json'},
        fromJson: ResgistrationResponse.fromJson,
      );
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      print("message: $e");
      await showErrorDialog('Registration Error', e.toString());
    }
  }

  signInUser() async {
    try {
      isLoading = true;
      notifyListeners();
      loginResponse = await _appService.post<LoginResponse>(
        "http://localhost:5500/api/v1/auth/login",
        {"email": emailAddress.text, "password": password.text},
        fromJson: LoginResponse.fromJson,
        headers: {'Content-Type': 'application/json'},
      );
      // persist token for other viewmodels to use
      if (loginResponse != null) {
        await _storage.write(key: 'auth_token', value: loginResponse!.token);
      }
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      notifyListeners();
      print(e.toString());
      await showErrorDialog('Login Error', e.toString());
    }
  }

  getOtp() async {
    try {
      isOTP = true;
      notifyListeners();
      otpValue = await _appService.generateOTP();
      isOTP = false;
      print(otpValue);
      notifyListeners();
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> signout() async {
    try {
      isLoading = true;
      notifyListeners();

      final endpoint = 'http://localhost:5500/api/v1/auth/signout';

      // attempt server-side signout (non-fatal)
      try {
        await _appService.post<Map<String, dynamic>>(
          endpoint,
          {},
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ${token ?? ''}',
          },
          fromJson: (json) => json,
        );
      } catch (e) {
        print('signout request failed: $e');
        await showErrorDialog('Signout Error', e.toString());
      }

      // clear local state and storage
      await _storage.delete(key: 'auth_token');
      user = null;
      loginResponse = null;
      otpValue = null;
      token = null;
      fullname.clear();
      emailAddress.clear();
      password.clear();
      organization.clear();
      otp.clear();

      isLoading = false;
      notifyListeners();

      // navigate to auth screen
      final ctx = AppRouter.navigatorKey.currentContext;
      if (ctx != null) {
        GoRouter.of(ctx).go('/auth');
      }
    } catch (e) {
      isLoading = false;
      notifyListeners();
      print('signout error: $e');
      await showErrorDialog('Signout Error', e.toString());
    }
  }



}
