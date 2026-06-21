import 'package:flutter/material.dart';
import 'package:ride_sharing/general/config/colors.dart';
import 'package:ride_sharing/general/utils/responsive.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String titlee;
  const CustomAppBar({super.key, required this.titlee,  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
        backgroundColor: AppColor.primaryPurple,
        centerTitle: true,
        leading: InkWell(
          onTap: (){
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppColor.whiteColor,
          ),
        ),
        title: Text(
          titlee,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColor.whiteColor,
            fontSize: 16,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
          textScaler:
                    TextScaler.linear(ScaleSize.textScaleFactor(context)),
        ),
      );
  }
  
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}