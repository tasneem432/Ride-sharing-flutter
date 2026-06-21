import 'package:flutter/material.dart';

class ReviewsScreen extends StatelessWidget {
  static const pageRoute = "/reviews-screen";
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Reviews Screen"),
      ),
    );
  }
}