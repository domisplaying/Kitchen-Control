import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/account_screen.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/services/auth_service.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_add_edit.dart';
import 'package:kitchen_control/widgets/closing/closing_edit_household.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class CreateHouseholdScreen extends StatefulWidget {
  static String routeName = "/createHousehold";

  @override
  State<CreateHouseholdScreen> createState() => _CreateHouseholdScreenState();
}

class _CreateHouseholdScreenState extends State<CreateHouseholdScreen> {
  var form = GlobalKey<FormState>();

  bool passwordVisibility = true;

  String? name;

  String? password;

  List users = [];

  bool? screenChange;

  bool saveForm() {
    bool isValid = form.currentState!.validate();
    if (isValid) {
      form.currentState!.save();

      FirestoreService fsService = FirestoreService();
      AuthService authService = AuthService();
      users.add(authService.getCurrentUser()!.email);
      fsService.createHousehold(name, users, password);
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
                ClosingEditHousehold(),
                Center(
                  child: Image.asset("images/painting_logo.PNG"),
                ),
                spacing_widget_50(),
                Container(
                  padding: EdgeInsets.only(right: 50, left: 50),
                  child: TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Name of Household...",
                    ),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value!.trim().isEmpty)
                        return 'Please provide a name.';
                      else if (value.length < 1)
                        return 'Please provide a name.';
                      else
                        return null;
                    },
                    onSaved: (value) { name = value; },
                  ),
                ),
                spacing_widget_20(),
                Container(
                  padding: EdgeInsets.only(right: 50, left: 50),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Password",
                      //errorText: "Incorrect password",
                      suffixIcon: IconButton(
                        icon: passwordVisibility
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                        onPressed: () => setState(
                                () => passwordVisibility = !passwordVisibility),
                      ),
                      border: OutlineInputBorder(),
                    ),
                    obscureText: passwordVisibility,
                    validator: (value) {
                      if (value == null)
                        return 'Please provide a password.';
                      else if (value.length < 6)
                        return 'Password must be at least 6 characters.';
                      else
                        return null;
                    },
                    onSaved: (value) {
                      password = value!;
                    },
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
                        Text("Household has been created successfully!"),));
                        Navigator.of(context).pushReplacementNamed(LayoutScreen.routeName);
                      }
                    },
                    child: Text("Create", style:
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
