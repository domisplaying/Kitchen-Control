import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';

class GeneralSettingsScreen extends StatelessWidget {
  static String routeName = "/generalSettings";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("General Settings"),
      ),
      body: Column(
        children: [
          spacing_widget_20(),
          Center(
            child: Icon(
              Icons.settings,
              color: Color(0xFF4169E1),
              size: 150,
            ),
          )
        ],
      ),
    );
  }
}
