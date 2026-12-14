import 'package:flutter/material.dart';
import 'package:kitchen_control/models/household.dart';
import 'package:kitchen_control/screens/account_screen.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_add_edit.dart';
import 'package:kitchen_control/widgets/closing/closing_edit_household.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class EditHouseholdScreen extends StatelessWidget {
  static String routeName = "/editHousehold";
  var form = GlobalKey<FormState>();

  String? name;

  String? password;

  bool? screenChange;

  bool saveForm(id) {
    bool isValid = form.currentState!.validate();
    if (isValid) {
      form.currentState!.save();
      print("Id of category" + id);

      FirestoreService fsService = FirestoreService();
      fsService.editHousehold(id, name, password);
      return true;
    }
    else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    Household selectedHousehold = ModalRoute.of(context)?.settings.arguments as Household;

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
                    initialValue: selectedHousehold.name,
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
                    initialValue: selectedHousehold.password,
                    decoration: InputDecoration(
                      hintText: "Password",
                      border: OutlineInputBorder(),
                    ),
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
                      screenChange = saveForm(selectedHousehold.id);
                      if (screenChange!) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
                        Text("Household has been updated successfully!"),));
                        Navigator.of(context).pushReplacementNamed(AccountScreen.routeName);
                      }
                    },
                    child: Text("Update", style:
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
