import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/home_screen.dart';
import 'package:kitchen_control/screens/search_screen.dart';
import 'package:kitchen_control/screens/settings_screen.dart';

class LayoutScreen extends StatefulWidget {
  static String routeName = "/layout";

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int selectedIndex = 0;

  final screens = [HomeScreen(), SearchScreen(), SettingsScreen()];
  final titles = ["My Kitchen", "Search Recipes", "General Settings"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(titles[selectedIndex]),
      ),
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
