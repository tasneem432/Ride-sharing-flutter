import 'package:flutter/material.dart';

class ManagePosts extends StatelessWidget {
  static const pageRoute = "/manage-posts-screen";
  const ManagePosts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Manage Posts Screen"),
      ),
    );
  }
}