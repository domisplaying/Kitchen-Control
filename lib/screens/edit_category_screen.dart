import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_edit_category.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

import '../widgets/spacing/spacing_widget_20.dart';

class EditCategoryScreen extends StatelessWidget {
  static String routeName = "/editCategory";
  var form = GlobalKey<FormState>();

  String? category;
  bool? screenChange;

  bool saveForm(String id) {
    bool isValid = form.currentState!.validate();
    if (isValid) {
      form.currentState!.save();
      print(category);
      print("Id of category" + id);

      FirestoreService fsService = FirestoreService();
      fsService.editCategory(id, category);
      return true;
    }
    else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    Category selectedCategory = ModalRoute.of(context)?.settings.arguments as Category;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
          margin: EdgeInsets.only(top: 110, bottom: 110),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              color: Color(0xFF8FC1FF)),
          child: Form(
            key: form,
            child: Column(
              children: [
                spacing_widget_10(),
                ClosingEditCategory(),
                Center(
                  child: Image.asset("images/painting_logo.PNG"),
                ),
                spacing_widget_50(),
                Container(
                  padding: EdgeInsets.only(right: 50, left: 50),
                  child: TextFormField(
                    initialValue: selectedCategory.category,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Name of Category...",
                    ),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value == null)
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
                        primary: Color(0XFF9FE2BF),
                        onPrimary: Colors.black
                    ),
                    onPressed: () {
                      screenChange = saveForm(selectedCategory.id);
                      if (screenChange!) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
                        Text("Category has been added successfully!"),));
                        Navigator.of(context).pushReplacementNamed(LayoutScreen.routeName);
                      }
                    },
                    child: Text("Edit", style:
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
