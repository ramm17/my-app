import 'package:flutter/material.dart';
import 'package:myapp/navigation/route.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Detail")),
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: TextButton(
          onPressed: () {
            Navigator.of(context).pushNamed(Routes.checkout);
          },
          child: Text(
            "Navigate to Checkout",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
