import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/add_category_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/for_screens/category_list.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
      return Column(
        children: [
          spacing_widget_20(),
          CategoryList(),
        ],
      );
  }
}
