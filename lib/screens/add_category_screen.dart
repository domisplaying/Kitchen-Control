import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/layout_screen.dart';

import '../widgets/spacing/spacing_widget_10.dart';
import '../widgets/spacing/spacing_widget_100.dart';
import '../widgets/spacing/spacing_widget_20.dart';
import '../widgets/spacing/spacing_widget_50.dart';

class AddCategoryScreen extends StatelessWidget {
  static String routeName = "/addCategory";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
          margin: EdgeInsets.only(top: 110, bottom: 110),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              color: Color(0xFF8FC1FF)),
          child: Column(
            children: [
              spacing_widget_10(),
              //closing button
              Center(
                child: Image.asset("images/painting_logo.PNG"),
              ),
              spacing_widget_50(),
              Container(
                padding: EdgeInsets.only(right: 50, left: 50),
                child: TextField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Name of Category...",
                  ),
                ),
              ),
              spacing_widget_50(),
              spacing_widget_50(),
              ButtonTheme(
                height: 200,
                minWidth: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: StadiumBorder(),
                    minimumSize: Size(180, 50),
                    primary: Color(0XFF9FE2BF),
                    onPrimary: Colors.black
                  ),
                  onPressed: () => Navigator.of(context).pushReplacementNamed(LayoutScreen.routeName),
                  child: Text("Add", style: 
                  TextStyle(
                    fontSize: 18
                  ),
                  ),
                ),
              ),
              spacing_widget_20(),
              Divider(
                thickness: 10,
                color: Colors.black,
              ),
              spacing_widget_20(),
            ],
          )),
    );
  }
}
