
import 'package:flutter/material.dart';
import 'package:ride_sharing/app/areas/screens/areas.dart';
import 'package:ride_sharing/app/home/widgets/custom_drawer_row.dart';
import 'package:ride_sharing/app/remaining_seat/screens/reamining_seat.dart';
import 'package:ride_sharing/app/status/screens/status.dart';
import 'package:ride_sharing/app/time_slot/screens/time_slot.dart';
import 'package:ride_sharing/app/transport_category/screens/transports_category.dart';
import 'package:ride_sharing/general/config/colors.dart';
import 'package:ride_sharing/general/utils/blank_space.dart';
import 'package:ride_sharing/general/utils/responsive.dart';

class CustomAdminDrawer extends StatelessWidget {
  const CustomAdminDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * .7,
      decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: AppColor.primaryPurple.withOpacity(.6),
          borderRadius: const BorderRadius.only(
              topRight: Radius.circular(20), bottomRight: Radius.circular(20))),
      child: Padding(
        padding: EdgeInsets.only(
          left: twelvePixelWidth(context),
          right: twentyPixelWidth(context),
          top: twentyPixelHeight(context) * 2,
          bottom: twentyPixelHeight(context),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(twentyPixelHeight(context) * 2),
            Image.asset(
              "assets/images/splash.png",
              width: twentyPixelWidth(context) * 4.5,
            ),
            horizontalSpace(twentyPixelWidth(context) * 2),
            Text(
              "Google Map\nApplication",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                fontFamily: "Poppins",
                color: AppColor.whiteColor,
              ),
              textScaler:
                  TextScaler.linear(ScaleSize.textScaleFactor(context)),
            ),
            verticalSpace(twentyPixelHeight(context) * 2),
            CustomDrawerRow(
              textt: "Transports Category",
              routee: TransportsCategory.pageRoute,
              widgett: Image.asset(
                "assets/images/broadcast.png",
                height: twentyPixelHeight(context),
              ),
            ),

            CustomDrawerRow(
              textt: "Areas",
              routee: Areas.pageRoute,
              widgett: Image.asset(
                "assets/images/broadcast.png",
                height: twentyPixelHeight(context),
              ),
            ),

            CustomDrawerRow(
              textt: "Remaining Seat",
              routee: RemainingSeatScreen.pageRoute,
              widgett: Image.asset(
                "assets/images/broadcast.png",
                height: twentyPixelHeight(context),
              ),
            ),

            CustomDrawerRow(
              textt: "Time Slot",
              routee: TimeSlot.pageRoute,
              widgett: Image.asset(
                "assets/images/broadcast.png",
                height: twentyPixelHeight(context),
              ),
            ),

            CustomDrawerRow(
              textt: "Status",
              routee: Status.pageRoute,
              widgett: Image.asset(
                "assets/images/broadcast.png",
                height: twentyPixelHeight(context),
              ),
            ),




            
            const Expanded(child: SizedBox()),
            const Divider(
              color: AppColor.whiteColor,
              height: 2,
            ),
            verticalSpace(twentyPixelHeight(context)),
            Center(
              child: Text(
                "Version 1.0.0",
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    fontFamily: "Poppins",
                    color: AppColor.whiteColor),
                textScaler:
                    TextScaler.linear(ScaleSize.textScaleFactor(context)),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}
