import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kitchen_control/models/category.dart';
import 'package:kitchen_control/screens/home_screen.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_add_edit.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';
import 'package:path/path.dart';

class AddItemScreen extends StatefulWidget {
  static String routeName = "/addItem";

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  var form = GlobalKey<FormState>();

  String? item;

  int? quantity;

  File? itemPhoto;

  String? category;

  bool? screenChange;

  bool saveForm(selectedCategory, context) {
    bool isValid = form.currentState!.validate();

    if (itemPhoto == null) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
      Text('Please include a food image!'),));
      return false;
    }

    if (isValid) {
      form.currentState!.save();
      FirestoreService fsService = FirestoreService();

      FirebaseStorage.instance.ref().child(DateTime.now().toString()+'_'+basename(
          itemPhoto!.path)).putFile(itemPhoto!).then((task) {
        task.ref.getDownloadURL().then((imageUrl) {
          selectedCategory.itemNames.add(item);
          selectedCategory.itemQuantities.add(quantity);
          selectedCategory.imageUrl.add(imageUrl);
          fsService.updateItem(selectedCategory.id, selectedCategory.itemNames, selectedCategory.itemQuantities, selectedCategory.imageUrl);
          Navigator.of(context).pop();
        });
        });

      fsService.updateItem(selectedCategory.id, selectedCategory.itemNames,
          selectedCategory.itemQuantities, selectedCategory.imageUrl);
      return true;
    }
    else {
      return false;
    }
  }

  Future<void> pickImage(mode) {
    ImageSource chosenSource = mode == 0 ? ImageSource.camera :
    ImageSource.gallery;
    return ImagePicker()
        .pickImage(source: chosenSource, maxWidth: 600, imageQuality: 50,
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
    Category selectedCategory = ModalRoute
        .of(context)
        ?.settings
        .arguments as Category;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: Container(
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          padding: EdgeInsets.only(right: 50, left: 50),
                          child: itemPhoto != null ? FittedBox(
                              fit: BoxFit.fill, child:  Image.file(itemPhoto!)) : Center(),
                      ),
                      Column(
                        children: [
                          Column(
                            children: [
                              TextButton.icon(icon: Icon(Icons.camera_alt),onPressed:
                                  () => pickImage(0), label: Text('Take Photo')),
                              TextButton.icon(icon: Icon(Icons.image),onPressed: () =>
                                  pickImage(1), label: Text('Add Image')),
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
                          onPrimary: Colors.black
                      ),
                      onPressed: () {
                        screenChange = saveForm(selectedCategory, context);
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
      ),
    );
  }
}
