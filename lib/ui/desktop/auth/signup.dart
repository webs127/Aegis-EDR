import 'package:endpointsaas/core/managers/color_manager.dart';
import 'package:endpointsaas/ui/desktop/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ColorManager.appbar,
      appBar: AppBar(
        backgroundColor: ColorManager.appbar,
        automaticallyImplyLeading: false,
        title: Text("Register"),
        actions: [
          TextButton(
            onPressed: () {
              context.read<AuthController>().changeView();
            },
            child: Text("Sign in"),
          ),
          const SizedBox(width: 20),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz)),
          SizedBox(width: 30),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Consumer<AuthController>(
            builder: (context, state, __) {
                return state.isLoading
                  ? SizedBox(
                    width: size.width,
                    height: size.height,
                    child: Center(child: CircularProgressIndicator()))
                  : Form(
                    key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 30),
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
                              controller: state.fullname,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Required";
                                }
                                return null;
                              },
                              cursorColor: ColorManager.black,
                              style: TextStyle(color: ColorManager.white),
                              decoration: InputDecoration(
                                fillColor: ColorManager.primary1,
                                filled: true,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.black),
                                ),
                                hintText: "Fullname",
                                hintStyle: TextStyle(color: ColorManager.white),
                              ),
                            ),
                          ),
                          SizedBox(height: size.height / 30),
                          SizedBox(
                            width: size.width / 3,
                            child: TextFormField(
                              controller: state.emailAddress,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Required";
                                }
                                if (!value.contains("@")) {
                                  return "@ missing";
                                }
                                return null;
                              },
                              cursorColor: ColorManager.black,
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
                              controller: state.organization,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Required";
                                }
                                return null;
                              },
                              cursorColor: ColorManager.black,
                              style: TextStyle(color: ColorManager.white),
                              decoration: InputDecoration(
                                fillColor: ColorManager.primary1,
                                filled: true,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.black),
                                ),
                                hintText: "Organization",
                                hintStyle: TextStyle(color: ColorManager.white),
                              ),
                            ),
                          ),
                          SizedBox(height: size.height / 30),
                          SizedBox(
                            width: size.width / 3,
                            child: TextFormField(
                              controller: state.password,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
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
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return "Required";
                                }
                                return null;
                              },
                              cursorColor: ColorManager.black,
                              style: TextStyle(color: ColorManager.white),
                              decoration: InputDecoration(
                                fillColor: ColorManager.primary1,
                                filled: true,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.black),
                                ),
                                hintText: "Confirm Password ",
                                hintStyle: TextStyle(color: ColorManager.white),
                              ),
                            ),
                          ),
                          SizedBox(height: size.height / 30),
                          SizedBox(
                            width: size.width / 3,
                            child: TextFormField(
                              controller: state.otp,
                              style: TextStyle(color: ColorManager.white),
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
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
                                suffixIcon: state.isOTP ? CircularProgressIndicator()  : TextButton(
                                  onPressed: () {
                                    state.getOtp();
                                    print(state.otpValue);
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
                                state.signUpNewUser();
                              }
                              //Navigator.pushNamed(context, RouteManager.dashboard);
                            },
                            child: Text(
                              "REGISTER",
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
      ),
    );
  }
}
