import 'package:flutter/material.dart';
import 'package:myapp/ckeckbox_emample2.dart';
import 'package:myapp/dropdown_example.dart';

class TabbarExample extends StatelessWidget {
  const TabbarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Tab Bar"),
          centerTitle: true,
          actions: [
            Builder(
              builder: (context) {
                return IconButton(
                  onPressed: () {
                    if (DefaultTabController.of(context).index == 0) {
                      DefaultTabController.of(context).animateTo(1);
                    } else {
                      DefaultTabController.of(context).animateTo(0);
                    }
                  },
                  icon: Icon(Icons.alarm),
                );
              },
            ),
          ],
          bottom: TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(text: "Home"),
              Tab(text: "Search"),
            ],
          ),
        ),
        body: TabBarView(children: [CkeckboxEmample2(), DropdownExample()]),
      ),
    );
  }
}
