import 'package:flutter/material.dart';
import 'package:myapp/navigation/route.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Checkout")),
      backgroundColor: Colors.purple,
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.of(context).pushNamed(Routes.success);
          },
          child: Text(
            "Navigate to Success",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
