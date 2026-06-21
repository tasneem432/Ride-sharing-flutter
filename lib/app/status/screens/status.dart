import 'package:flutter/material.dart';

class Status extends StatelessWidget {
  static const pageRoute = "/status-screen";
  const Status({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("status Screen"),
      ),
    );
  }
}