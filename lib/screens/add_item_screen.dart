import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/home_screen.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_add_edit.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class AddItemScreen extends StatelessWidget {
  static String routeName = "/addItem";
  var form = GlobalKey<FormState>();

  String? item;
  int? quantity;
  String? category;
  bool? screenChange;

  bool saveForm(selectedCategory) {
    bool isValid = form.currentState!.validate();
    if (isValid) {
      form.currentState!.save();

      selectedCategory.itemNames.add(item);
      selectedCategory.itemQuantities.add(quantity);

      FirestoreService fsService = FirestoreService();
      fsService.addToCategory(selectedCategory.id, selectedCategory.category,
          selectedCategory.itemNames, selectedCategory.itemQuantities);
      return true;
    }
    else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    Category selectedCategory = ModalRoute
        .of(context)
        ?.settings
        .arguments as Category;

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
                      hintText: "Name of Item...",
                    ),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value!.trim().isEmpty)
                        return 'Please provide an item.';
                      else if (value.length < 1)
                        return 'Please provide an item.';
                      else
                        return null;
                    },
                    onSaved: (value) {
                      item = value;
                    },
                  ),
                ),
                spacing_widget_20(),
                Container(
                  padding: EdgeInsets.only(right: 50, left: 50),
                  child: TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Quantity of Item...",
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.trim().isEmpty)
                        return "Please provide a quantity for the Item.";
                      else if (double.tryParse(value) == null)
                        return "Please provide a valid quantity for the Item.";
                      else
                        return null;
                    },
                    onSaved: (value) {
                      quantity = int.parse(value!);
                    },
                  ),
                ),
                spacing_widget_20(),
                Divider(
                  thickness: 10,
                  color: Colors.black,
                ),
                spacing_widget_20(),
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
                      screenChange = saveForm(selectedCategory);
                      if (screenChange!) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content:
                            Text("Item has been added successfully!"),));
                        Navigator.of(context).pushReplacementNamed(
                            LayoutScreen.routeName);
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
              ],
            ),
          )),
    );
  }
}
