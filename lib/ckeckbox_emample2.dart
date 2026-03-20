import 'package:faker/faker.dart';
import 'package:flutter/material.dart';

class CkeckboxEmample2 extends StatefulWidget {
  const CkeckboxEmample2({super.key});

  @override
  State<CkeckboxEmample2> createState() => _CkeckboxEmample2State();
}

class _CkeckboxEmample2State extends State<CkeckboxEmample2> {
  List<String> selectedFood = [];
  List<String> foods = List.generate(
    100,
    (index) => "$index - ${Faker().food.dish()}",
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return CheckboxListTile(
            value: selectedFood.contains(foods[index]),
            onChanged: (value) {
              if (selectedFood.length >= 5 && value == true) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    action: SnackBarAction(
                      label: "Undo",
                      textColor: Colors.white,
                      onPressed: () {},
                    ),
                    content: Text("You cannot select more than 5 items."),
                  ),
                );
                return;
              }
              if (value == true) {
                selectedFood.add(foods[index]);
              } else {
                selectedFood.remove(foods[index]);
              }
              setState(() {});
            },
            title: Text(
              foods[index],
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          );
        },
        itemCount: foods.length,
      ),
    );
  }
}
