import 'package:flutter/material.dart';

class MyPosts extends StatelessWidget {
  static const pageRoute = "/my-posts";
  const MyPosts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("My Posts Screen"),
      ),
    );
  }
}