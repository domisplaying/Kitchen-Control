import 'package:flutter/material.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_add_edit.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class AddItemScreen extends StatefulWidget {
  static String routeName = "/addItem";

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  var form = GlobalKey<FormState>();
  String? item;
  int? quantity;
  String? itemPhotoAsset;
  bool? screenChange;

  final List<String> _presetImages = [
    'images/kitchen_control_logo.PNG',
    'images/painting_logo.PNG',
  ];

  bool saveForm(Category selectedCategory, BuildContext context) {
    bool isValid = form.currentState!.validate();
    if (isValid) {
      form.currentState!.save();
      FirestoreService fsService = FirestoreService();
      selectedCategory.itemNames.add(item);
      selectedCategory.itemQuantities.add(quantity);
      selectedCategory.imageUrl.add(itemPhotoAsset ?? 'images/kitchen_control_logo.PNG');
      fsService.updateItem(
        selectedCategory.id,
        selectedCategory.itemNames,
        selectedCategory.itemQuantities,
        selectedCategory.imageUrl,
      );
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    Category selectedCategory =
        ModalRoute.of(context)?.settings.arguments as Category;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 110),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            color: Color(0xFF8FC1FF),
          ),
          child: Form(
            key: form,
            child: Column(
              children: [
                spacing_widget_10(),
                ClosingAddEdit(),
                Center(child: Image.asset("images/painting_logo.PNG")),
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
                      if (value == null || value.trim().isEmpty) {
                        return 'Please provide an item.';
                      }
                      return null;
                    },
                    onSaved: (value) => item = value,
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
                      if (value == null || value.trim().isEmpty) {
                        return "Please provide a quantity for the Item.";
                      } else if (int.tryParse(value) == null) {
                        return "Please provide a valid quantity for the Item.";
                      }
                      return null;
                    },
                    onSaved: (value) => quantity = int.parse(value!),
                  ),
                ),
                spacing_widget_20(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton.icon(
                      icon: Icon(Icons.image),
                      onPressed: () {
                        setState(() {
                          itemPhotoAsset = _presetImages[0];
                        });
                      },
                      label: Text('Use Fridge Icon'),
                    ),
                    TextButton.icon(
                      icon: Icon(Icons.auto_awesome),
                      onPressed: () {
                        setState(() {
                          itemPhotoAsset = _presetImages[1];
                        });
                      },
                      label: Text('Use Kitchen Icon'),
                    ),
                  ],
                ),
                if (itemPhotoAsset != null)
                  Image.asset(itemPhotoAsset!, height: 60),
                spacing_widget_20(),
                Divider(thickness: 10, color: Colors.black),
                spacing_widget_20(),
                ButtonTheme(
                  height: 200,
                  minWidth: 100,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      minimumSize: Size(180, 50),
                      backgroundColor: Color(0XFF9FE2BF),
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      screenChange = saveForm(selectedCategory, context);
                      if (screenChange == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Item has been added successfully!")),
                        );
                        Navigator.of(context)
                            .pushReplacementNamed(LayoutScreen.routeName);
                      }
                    },
                    child: Text("Add", style: TextStyle(fontSize: 18)),
                  ),
                ),
                spacing_widget_20(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
