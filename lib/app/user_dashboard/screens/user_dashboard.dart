import 'package:flutter/material.dart';

class UserDashboard extends StatelessWidget {
  static const pageRoute = "/user-dashboard";
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("User Dashboard Screen"),
      ),
    );
  }
}