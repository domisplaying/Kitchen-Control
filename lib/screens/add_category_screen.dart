import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_add_edit.dart';

import '../widgets/spacing/spacing_widget_10.dart';
import '../widgets/spacing/spacing_widget_20.dart';
import '../widgets/spacing/spacing_widget_50.dart';

class AddCategoryScreen extends StatelessWidget {
  static String routeName = "/addCategory";
  var form = GlobalKey<FormState>();

  String? category;
  List itemNames = [];
  List itemQuantities = [];
  List imageUrl = [];
  bool? screenChange;

  bool saveForm() {
    bool isValid = form.currentState!.validate();
    if (isValid) {
      form.currentState!.save();
      print(category);

      FirestoreService fsService = FirestoreService();
      fsService.addCategory(category, itemNames, itemQuantities, imageUrl);
      return true;
    }
    else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
          margin: EdgeInsets.only(top: 110),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              color: Color(0xFF8FC1FF)),
          child: Form(
            key: form,
            child: Column(
              children: [
                spacing_widget_10(),
                ClosingAddEdit(),
                Center(
                  child: Image.asset("images/painting_logo.PNG"),
                ),
                spacing_widget_50(),
                Container(
                  padding: EdgeInsets.only(right: 50, left: 50),
                  child: TextFormField(
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Name of Category...",
                    ),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value!.trim().isEmpty)
                        return 'Please provide a category.';
                      else if (value.length < 1)
                        return 'Please provide a category.';
                      else
                        return null;
                    },
                    onSaved: (value) { category = value; },
                  ),
                ),
                spacing_widget_50(),
                ButtonTheme(
                  height: 200,
                  minWidth: 100,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      minimumSize: Size(180, 50),
                      backgroundColor: Color(0XFF9FE2BF),
                      foregroundColor: Colors.black
                    ),
                    onPressed: () {
                      screenChange = saveForm();
                      if (screenChange!) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
                        Text("Category has been added successfully!"),));
                        Navigator.of(context).pushReplacementNamed(LayoutScreen.routeName);
                      }
                      },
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
            ),
          )),
    );
  }
}
