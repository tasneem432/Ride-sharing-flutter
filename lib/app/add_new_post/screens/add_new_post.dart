import 'package:flutter/material.dart';

class AddNewPost extends StatelessWidget {
  static const pageRoute = "/add-new-posts";
  const AddNewPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Add New Post Screen"),
      ),
    );
  }
}