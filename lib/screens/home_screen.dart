import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/add_category_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/for_screens/catergory_list.dart';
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
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                shape: StadiumBorder(),
                minimumSize: Size(180, 50),
                primary: Colors.white,
                onPrimary: Color(0XFF898989)
              ),
              onPressed: () => Navigator.of(context).pushReplacementNamed(AddCategoryScreen.routeName),
              icon: Icon(
                Icons.add,
                color: Color(0XFF4169E1),
                ),
              label: Text("Create Category"))
          ),
          spacing_widget_50(),
          CategoryList(),
        ],
      );
  }
}
