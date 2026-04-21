import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/ui/desktop/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ColorManager.appbar,
      appBar: AppBar(
        backgroundColor: ColorManager.appbar,
        automaticallyImplyLeading: false,
        title: Text("Login"),
        actions: [
          Text("Admin"),
          SizedBox(width: 30),
          TextButton(
            onPressed: () {
              context.read<AuthController>().changeView();
            },
            child: Text("Sign up"),
          ),
          const SizedBox(width: 20),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz)),
          SizedBox(width: 30),
        ],
      ),
      body: Center(
        child: Consumer<AuthController>(
          builder: (context, state, __) {
            return Form(
              key: _formKey,
              child: state.isSigninLoading
                  ? Center(child: CircularProgressIndicator())
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock, size: 100),
                        SizedBox(height: 30),
                        Text(
                          "Aegis Admin Panel",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: ColorManager.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: size.height / 30),
                        SizedBox(
                          width: size.width / 3,
                          child: TextFormField(
                            controller: state.emailAddress,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Required";
                              }
                              return null;
                            },
                            cursorColor: ColorManager.white,
                            style: TextStyle(color: ColorManager.white),
                            decoration: InputDecoration(
                              fillColor: ColorManager.primary1,
                              filled: true,
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              ),
                              hintText: "Email Address",
                              hintStyle: TextStyle(color: ColorManager.white),
                            ),
                          ),
                        ),
                        SizedBox(height: size.height / 30),
                        SizedBox(
                          width: size.width / 3,
                          child: TextFormField(
                            cursorColor: ColorManager.white,
                            controller: state.password,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Required";
                              }
                              return null;
                            },
                            style: TextStyle(color: ColorManager.white),
                            decoration: InputDecoration(
                              fillColor: ColorManager.primary1,
                              filled: true,
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              ),
                              hintText: "Password",
                              hintStyle: TextStyle(color: ColorManager.white),
                            ),
                          ),
                        ),
                        SizedBox(height: size.height / 30),
                        SizedBox(
                          width: size.width / 3,
                          child: TextFormField(
                            cursorColor: ColorManager.white,
                            style: TextStyle(color: ColorManager.white),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Required";
                              }
                              if (int.parse(value) != state.otpValue) {
                                return "Incorrect OTP";
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              fillColor: ColorManager.primary1,
                              filled: true,
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              ),
                              hintText: "OTP",
                              suffixIcon: state.isOTP
                                  ? CircularProgressIndicator()
                                  : TextButton(
                                      onPressed: () {
                                        state.getOtp();
                                      },
                                      child: Text("Request OTP"),
                                    ),
                              hintStyle: TextStyle(color: ColorManager.white),
                            ),
                          ),
                        ),
                        SizedBox(height: size.height / 30),
                        MaterialButton(
                          height: 50,
                          minWidth: size.width / 3,
                          color: ColorManager.blue,
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              state.signInUser();
                            }
                            // Navigator.pushNamed(context, RouteManager.dashboard);
                          },
                          child: Text(
                            "LOG IN",
                            style: TextStyle(
                              color: ColorManager.white,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        SizedBox(height: size.height / 30),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}
