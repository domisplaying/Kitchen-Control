import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_add_edit.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

import 'layout_screen.dart';

class EditItemScreen extends StatefulWidget {
  static String routeName = "/editItem";

  @override
  State<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends State<EditItemScreen> {
  var form = GlobalKey<FormState>();

  String? id;

  String? item;

  String? category;

  int? quantity;

  File? itemPhoto;

  bool? screenChange;

  FirestoreService fsService = FirestoreService();

  bool saveForm(selectedItem) {
    bool isValid = form.currentState!.validate();
    if (isValid) {
      form.currentState!.save();

      id = selectedItem[0].id;

      selectedItem[0].itemNames[selectedItem[1]] = item;
      selectedItem[0].itemQuantities[selectedItem[1]] = quantity;
      selectedItem[0].imageUrl[selectedItem[1]] = itemPhoto;

      fsService.updateItem(id, selectedItem[0].itemNames,
          selectedItem[0].itemQuantities, selectedItem[0].imageUrl);
      return true;
    } else {
      return false;
    }
  }

  Future<void> pickImage(mode) {
    ImageSource chosenSource =
        mode == 0 ? ImageSource.camera : ImageSource.gallery;
    return ImagePicker()
        .pickImage(
            source: chosenSource,
            maxWidth: 600,
            imageQuality: 50,
            maxHeight: 150)
        .then((imageFile) {
      if (imageFile != null) {
        setState(() {
          itemPhoto = File(imageFile.path);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    List selectedItem = ModalRoute.of(context)?.settings.arguments as List;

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
                    initialValue: selectedItem[0].itemNames[selectedItem[1]],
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
                    initialValue: selectedItem[0]
                        .itemQuantities[selectedItem[1]]
                        .toString(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Quantity of Item...",
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.trim().isEmpty)
                        return "Please provide a quantity for the Item.";
                      else if (int.tryParse(value) == null)
                        return "Please provide a valid quantity for the Item.";
                      else if (int.tryParse(value)! < 1)
                        return "Please provide a quantity that is more than 1";
                      else
                        return null;
                    },
                    onSaved: (value) {
                      quantity = int.parse(value!);
                    },
                  ),
                ),
                spacing_widget_20(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.only(right: 50, left: 50),
                      child: selectedItem[0].imageUrl[selectedItem[1]] != null
                          ? FittedBox(
                              fit: BoxFit.fill,
                              child: Image.file(
                                  selectedItem[0].imageUrl[selectedItem[1]]!))
                          : Center(),
                    ),
                    Column(
                      children: [
                        Column(
                          children: [
                            TextButton.icon(
                                icon: Icon(Icons.camera_alt),
                                onPressed: () => pickImage(0),
                                label: Text('Take Photo')),
                            TextButton.icon(
                                icon: Icon(Icons.image),
                                onPressed: () => pickImage(1),
                                label: Text('Add Image')),
                          ],
                        )
                      ],
                    )
                  ],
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
                        onPrimary: Colors.black),
                    onPressed: () {
                      screenChange = saveForm(selectedItem);
                      if (screenChange!) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text("Item has been updated successfully!"),
                        ));
                        Navigator.of(context)
                            .pushReplacementNamed(LayoutScreen.routeName);
                      }
                    },
                    child: Text(
                      "Update",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                spacing_widget_20(),
                //spacing_widget_20(),
              ],
            ),
          )),
    );
  }
}
