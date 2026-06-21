import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ride_sharing/app/admin_dashboard/screens/admin_dashboard.dart';
import 'package:ride_sharing/general/config/colors.dart';
import 'package:ride_sharing/general/config/config.dart';
import 'package:ride_sharing/general/utils/blank_space.dart';
import 'package:ride_sharing/general/utils/responsive.dart';

class SplashScreen extends StatefulWidget {
  static const pageRoute = "/splash-screen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 5), () {
      Get.offAll(() => AdminDashboard());
    });

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.lightPurple,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/splash.png",
                width: twentyPixelWidth(context) * 8,
                height: twentyPixelWidth(context) * 8,
              ),
              verticalSpace(twentyPixelHeight(context)),
              Text(
                AppConfig.appName,
                textAlign: TextAlign.center,
                style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                fontFamily: "Poppins",
                color: AppColor.darkPurple
              
              ),
              textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context)),)
            ],
          ),
        ),
      ),
    );
  }
}