import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class GeneralSettingsScreen extends StatelessWidget {
  static String routeName = "/generalSettings";

  Function setTheme;
  GeneralSettingsScreen(this.setTheme);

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
          ),
          spacing_widget_50(),
          Text("Color Themes"),
          spacing_widget_20(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {setTheme("Orange");},
                child: Text("Orange"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: CircleBorder(),
                  minimumSize: Size(50, 50)
                ),
              ),
              ElevatedButton(
                onPressed: () {setTheme("Purple");},
                child: Text("Purple"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: CircleBorder(),
                    minimumSize: Size(50, 50)
                ),
              ),
              ElevatedButton(
                onPressed: () {setTheme("Pink");},
                child: Text("Pink"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: CircleBorder(),
                  minimumSize: Size(50, 50)
                ),
              ),
            ]
          ),
        ],
      ),
    );
  }
}
