import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Success")),
      backgroundColor: Colors.lightBlue,
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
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
