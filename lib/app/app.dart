import 'package:endpointsaas/app/router/router.dart';
import 'package:endpointsaas/ui/desktop/auth/auth_controller.dart';
import 'package:endpointsaas/ui/desktop/dashboard/dashboard_viewmodel.dart';
import 'package:endpointsaas/ui/desktop/devices/devices_viewmodel.dart';
import 'package:endpointsaas/ui/desktop/landing/landing_controller.dart';
import 'package:endpointsaas/ui/desktop/live%20monitoring/livemonitoring_viewmodel.dart';
import 'package:endpointsaas/ui/desktop/policies/policies_viewmodel.dart';
import 'package:endpointsaas/ui/desktop/users/users_viewmodel.dart';
import 'package:endpointsaas/ui/mobile/auth/mobile_auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

final String url = "32ed1e2b1dd7.ngrok-free.app";

class MyApp extends StatelessWidget {
  const MyApp._internal();
  static const MyApp instance = MyApp._internal();
  factory MyApp() => instance;  

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LandingController()),
        ChangeNotifierProvider(create: (_) => DashboardViewmodel()),
        ChangeNotifierProvider(create: (_) => LivemonitoringViewmodel()),
        ChangeNotifierProvider(create: (_) => PoliciesViewmodel()),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => MobileAuthController()),
        ChangeNotifierProvider(create: (_) => UsersViewModel()),
        ChangeNotifierProvider(create: (_) => DevicesViewModel()),
      ],
      child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'Aegis',
              themeMode: ThemeMode.system,
              scrollBehavior: const _AppScrollBehavior(),
              routeInformationProvider: AppRouter.router.routeInformationProvider,
              routeInformationParser: AppRouter.router.routeInformationParser,
              routerDelegate: AppRouter.router.routerDelegate,
            ),
    );
  }
}

class _AppScrollBehavior extends ScrollBehavior {
  const _AppScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics();
  }
}