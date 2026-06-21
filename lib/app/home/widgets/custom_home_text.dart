import 'package:flutter/material.dart';
import 'package:ride_sharing/general/config/colors.dart';
import 'package:ride_sharing/general/utils/responsive.dart';

class CustomHomeText extends StatelessWidget {
  final String leftText;
  final String rightText;
  const CustomHomeText(
      {super.key, required this.leftText, required this.rightText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: twentyPixelWidth(context), right: twentyPixelWidth(context)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            leftText,
            textScaler:
                        TextScaler.linear(ScaleSize.textScaleFactor(context)),
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: "Poppins",
                color: AppColor.blackColor),
          ),
          Text(
            rightText,
            textScaler:
                        TextScaler.linear(ScaleSize.textScaleFactor(context)),
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                fontFamily: "Poppins",
                color: AppColor.blackColor),
          )
        ],
      ),
    );
  }
}
