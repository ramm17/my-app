import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InputExaple extends StatefulWidget {
  const InputExaple({super.key});

  @override
  State<InputExaple> createState() => _InputExapleState();
}

/* Switch Example */
class _InputExapleState extends State<InputExaple> {
  bool switchValue = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: AnimatedContainer(
        color: switchValue ? Colors.blueGrey : Colors.white,
        duration: Duration(milliseconds: 300),
        width: double.infinity,
        child: Column(
          children: [
            CupertinoSwitch(
              value: switchValue,
              activeTrackColor: Colors.green,
              inactiveTrackColor: Colors.grey,
              // inactiveThumbColor: Colors.red,
              // activeTrackColor: Colors.blue,
              // inactiveTrackColor: Colors.amber,
              onChanged: (value) {
                setState(() {
                  switchValue = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
