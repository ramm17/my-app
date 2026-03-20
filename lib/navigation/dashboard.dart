import 'package:flutter/material.dart';
import 'package:myapp/navigation/route.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      backgroundColor: Colors.pinkAccent,
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.of(context).pushNamed(Routes.productDetail);
          },
          child: Text(
            "Navigate to Product Detail",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
