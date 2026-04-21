// import 'package:flutter/material.dart';
// import 'package:secs/ui/desktop/auth/desktopauth.dart';
// import 'package:secs/ui/desktop/dashboard/dashboard.dart';
// import 'package:secs/ui/desktop/endpoint/endpoint.dart';
// import 'package:secs/ui/desktop/login/login.dart';
// import 'package:secs/ui/desktop/overview/overview.dart';
// import 'package:secs/ui/desktop/register/register.dart';
// import 'package:secs/ui/mobile/auth/auth.dart';
// import 'package:secs/ui/mobile/auth/mobile_loginview.dart';
// import 'package:secs/ui/mobile/auth/mobile_registerview.dart';
// import 'package:secs/ui/mobile/mobile_dashboard.dart';
// import 'package:secs/utility/platform_home.dart';

// class RouteManager {
//   static const String platform = "/";
//   static const String login = "/login";
//   static const String register = "/register";
//   static const String dashboard = "/dashboard";
//   static const String overview = "/overview";
//   static const String endpoint = "/endpoint";
//   static const String auth = "/auth";
//   static const String desktopauth = "/desktopauth";
//   static const String mobileDashboard = "/mobileDashboard";
//   static const String mobilelogin = "/mobilelogin";
//   static const String mobileregister = "/mobileregister";
// }

// class Routes {
//   static Route<dynamic> getRoutes(RouteSettings settings) {
//     switch (settings.name) {
//       case RouteManager.platform:
//         return MaterialPageRoute(builder: (_) => PlatformAdaptiveHome());
//       case RouteManager.login:
//         return MaterialPageRoute(builder: (_) => LoginScreen());
//       case RouteManager.register:
//         return MaterialPageRoute(builder: (_) => RegisterScreen());
//       case RouteManager.dashboard:
//         return MaterialPageRoute(builder: (_) => DashboardScreen());
//       case RouteManager.auth:
//         return MaterialPageRoute(builder: (_) => AuthScreen());
//       case RouteManager.mobilelogin:  
//         return MaterialPageRoute(builder: (_) => MobileLoginScreen());
//       case RouteManager.mobileregister:
//         return MaterialPageRoute(builder: (_) => MobileRegisterScreen());
//       case RouteManager.mobileDashboard:
//         return MaterialPageRoute(builder: (_) => MobileDashboard());
//       case RouteManager.overview:
//         return MaterialPageRoute(builder: (_) => OverviewScreen());
//       case RouteManager.endpoint:
//         return MaterialPageRoute(builder: (_) => EndpointScreen());
//               case RouteManager.desktopauth:
//         return MaterialPageRoute(builder: (_) => DesktopAuthScreen());
//       default:
//         return unDefined();
//     }
//   }
// }

// Route unDefined() {
//   return MaterialPageRoute(builder: (_) => Scaffold());
// }
