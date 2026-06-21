import 'package:get/get.dart';
import 'package:ride_sharing/app/add_new_post/screens/add_new_post.dart';
import 'package:ride_sharing/app/admin_dashboard/screens/admin_dashboard.dart';
import 'package:ride_sharing/app/areas/screens/areas.dart';
import 'package:ride_sharing/app/home/screens/home.dart';
import 'package:ride_sharing/app/manage_posts/screens/manage_posts.dart';
import 'package:ride_sharing/app/my_posts/screens/my_posts.dart';
import 'package:ride_sharing/app/remaining_seat/screens/reamining_seat.dart';
import 'package:ride_sharing/app/reviews/screens/reviews.dart';
import 'package:ride_sharing/app/splash/splash_screen.dart';
import 'package:ride_sharing/app/status/screens/status.dart';
import 'package:ride_sharing/app/time_slot/screens/time_slot.dart';
import 'package:ride_sharing/app/transport_category/screens/transports_category.dart';
import 'package:ride_sharing/app/user_dashboard/screens/user_dashboard.dart';

class AppPages {
  static final routes=[
    GetPage(name: SplashScreen.pageRoute, page: () => const SplashScreen()),
    GetPage(name: HomeScreen.pageRoute, page: () =>  HomeScreen()),


    GetPage(name: AddNewPost.pageRoute, page: () =>  AddNewPost()),
    GetPage(name: AdminDashboard.pageRoute, page: () =>  AdminDashboard()),
    GetPage(name: Areas.pageRoute, page: () =>  Areas()),
    GetPage(name: ManagePosts.pageRoute, page: () =>  ManagePosts()),
    GetPage(name: MyPosts.pageRoute, page: () =>  MyPosts()),
    GetPage(name: RemainingSeatScreen.pageRoute, page: () =>  RemainingSeatScreen()),
    GetPage(name: ReviewsScreen.pageRoute, page: () =>  ReviewsScreen()),
    GetPage(name: Status.pageRoute, page: () =>  Status()),
    GetPage(name: TimeSlot.pageRoute, page: () =>  TimeSlot()),

    GetPage(name: TransportsCategory.pageRoute, page: () =>  TransportsCategory()),
    GetPage(name: UserDashboard.pageRoute, page: () =>  UserDashboard()),

    





  ];
}