
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ride_sharing/app/splash/splash_screen.dart';
import 'package:ride_sharing/general/routes/app_pages.dart';
import 'package:ride_sharing/general/utils/initial_bindings.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: InitialBinding(),
      theme: ThemeData(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.pageRoute,
      getPages: AppPages.routes,
    );
  }
}
