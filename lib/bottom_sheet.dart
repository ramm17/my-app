import 'package:faker/faker.dart' hide Image;
import 'package:flutter/material.dart';

class BottomSheeetExample extends StatelessWidget {
  const BottomSheeetExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(
            10,
            (index) => ListTile(
              title: Text(Faker().person.name()),
              subtitle: Text(Faker().address.city()),
              leading: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(60),
                child: Image.network(
                  Faker().image.image(),
                  height: 60,
                  width: 60,
                  fit: BoxFit.cover,
                ),
              ),
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      ),
    );
  }
}
