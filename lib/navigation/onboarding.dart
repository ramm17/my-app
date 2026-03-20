import 'package:flutter/material.dart';
import 'package:myapp/navigation/route.dart';

class OnboardingScreen extends StatelessWidget {
  final String title;
  const OnboardingScreen({super.key, this.title = ""});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Onboarding")),
      backgroundColor: Colors.green,
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.of(context).pushNamed(Routes.login);
          },
          child: Text(
            "Navigate to Login",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
