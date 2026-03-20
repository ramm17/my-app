import 'package:flutter/material.dart';
import 'package:myapp/navigation/route.dart';

class SplashScreeen extends StatelessWidget {
  const SplashScreeen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Splash Screen")),
      backgroundColor: Colors.amber,
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.of(context).pushReplacementNamed(Routes.onboarding);
          },
          child: Text(
            "Navigate to Onboarding",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
