import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/utils/app_theme.dart';
import 'routes/routes.dart';
import 'utils/token_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TokenManager.load();
  runApp(GetMaterialApp.router(
    title: 'Beyondly',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    routerDelegate: router.routerDelegate,
    routeInformationParser: router.routeInformationParser,
    routeInformationProvider: router.routeInformationProvider,
  ));
}
