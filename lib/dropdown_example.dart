import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

class DropdownExample extends StatefulWidget {
  const DropdownExample({super.key});

  @override
  State<DropdownExample> createState() => _DropdownExampleState();
}

class _DropdownExampleState extends State<DropdownExample> {
  String? selectedFood;
  List<String> foods = List.generate(
    100,
    (index) => "$index - ${Faker().food.dish()}",
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: Container(
        child: Column(
          children: [
            DropdownButton<String>(
              items: foods
                  .map(
                    (e) => DropdownMenuItem<String>(child: Text(e), value: e),
                  )
                  .toList(),
              value: selectedFood,
              hint: Text("Select Food"),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              isExpanded: true,
              onChanged: (value) {
                setState(() {
                  selectedFood = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
