import 'package:endpointsaas/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);
  //await SharedPreferenceLocalStorage.getInstance();
  runApp(MyApp());
}
