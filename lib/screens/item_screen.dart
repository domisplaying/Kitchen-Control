import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/home_screen.dart';
import 'package:kitchen_control/screens/search_screen.dart';
import 'package:kitchen_control/screens/settings_screen.dart';
import 'package:kitchen_control/widgets/for_screens/item_list.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';

import '../widgets/spacing/spacing_widget_50.dart';

class ItemScreen extends StatefulWidget {
  static String routeName = "/item_screen";

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  int selectedIndex = 0;

  final screens = [HomeScreen(), SearchScreen(), SettingsScreen()];
  final titles = ["My Kitchen", "Search Recipes", "General Settings"];

  @override
  Widget build(BuildContext context) {
    Category selectedCategory = ModalRoute.of(context)?.settings.arguments as Category;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(selectedCategory.category),
      ),
      body: ItemList(),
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
