import 'package:flutter/material.dart';
import 'package:myapp/alert_dialog_box.dart';
import 'package:myapp/bottom_sheet.dart';
import 'package:myapp/ckeckbox_emample2.dart';
import 'package:myapp/dropdown_example.dart';
import 'package:myapp/input_exaple.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

int currentIndex = 0;
final PageController pageController = PageController();

class _NavigationExampleState extends State<NavigationExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Navigation Example"), centerTitle: true),
      body: PageView(
        controller: pageController,
        onPageChanged: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        children: [
          Container(
            child: Column(
              children: [
                TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialogBox();
                      },
                    );
                  },
                  child: Text("Show alert dialog box."),
                ),
                TextButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      isScrollControlled: true,
                      enableDrag: true,

                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.8,
                      ),
                      builder: (context) {
                        return BottomSheeetExample();
                      },
                    );
                  },
                  child: Text("Show Bottom Sheet"),
                ),
              ],
            ),
          ),
          CkeckboxEmample2(),
          DropdownExample(),
          InputExaple(),
        ],
      ),
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
          pageController.animateToPage(
            value,
            duration: Duration(microseconds: 300),
            curve: Curves.linear,
          );
        },
        items: [
          SalomonBottomBarItem(
            title: Text("Home"),
            selectedColor: Colors.red,
            icon: Icon(Icons.home),
          ),
          SalomonBottomBarItem(
            title: Text("More"),
            selectedColor: Colors.green,
            icon: Icon(Icons.more),
          ),
          SalomonBottomBarItem(
            title: Text("Search"),
            selectedColor: Colors.purple,
            icon: Icon(Icons.search),
          ),
          SalomonBottomBarItem(
            title: Text("Profile"),
            selectedColor: Colors.indigo,
            icon: Icon(Icons.person),
          ),
        ],
      ),
    );
  }
}
