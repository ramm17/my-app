import 'package:flutter/material.dart';
import 'package:myapp/navigation/route.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      backgroundColor: Colors.blue,
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(Routes.dashboard, (route) => false);
          },
          child: Text(
            "Navigate to Dashboard",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
