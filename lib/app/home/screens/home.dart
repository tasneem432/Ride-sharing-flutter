
import 'package:flutter/material.dart';
import 'package:ride_sharing/app/home/screens/custom_home_drawer.dart';
import 'package:ride_sharing/general/config/colors.dart';
import 'package:ride_sharing/general/utils/blank_space.dart';
import 'package:ride_sharing/general/utils/responsive.dart';

class HomeScreen extends StatelessWidget {
  static const pageRoute = "/home-screen";
   const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomHomeDrawer(),
      backgroundColor: AppColor.lightPurple,
      appBar: AppBar(
        backgroundColor: AppColor.primaryPurple,
        title: Text(
          "Home",
          textScaler:
                        TextScaler.linear(ScaleSize.textScaleFactor(context)),
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              fontFamily: "Poppins",
              color: AppColor.whiteColor),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(twentyPixelHeight(context)),

          ],
        ),
      ),
    );
  }
}
