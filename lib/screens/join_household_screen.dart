import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:kitchen_control/models/household.dart';
import 'package:kitchen_control/screens/account_screen.dart';
import 'package:kitchen_control/services/auth_service.dart';
import 'package:kitchen_control/services/firestore_service.dart';
import 'package:kitchen_control/widgets/closing/closing_before_login.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';

import '../widgets/spacing/spacing_widget_10.dart';

class JoinHouseholdScreen extends StatefulWidget {
  static String routeName = "/joinHousehold";

  @override
  State<JoinHouseholdScreen> createState() => _JoinHouseholdScreenState();
}

class _JoinHouseholdScreenState extends State<JoinHouseholdScreen> {
  var nameController = TextEditingController();
  FirestoreService fsService = FirestoreService();
  bool passwordVisibility = true;

  String? name;
  String? password;
  dynamic household;

  var form= GlobalKey<FormState>();

  join(allHouseholds) {
    bool isValid = form.currentState!.validate();

    if (isValid) {
      form.currentState!.save();

      print("name: " + name!);
      print("password: " + password!);

      //getAllHouseholds();

      print("All households: " + allHouseholds.toString());
      print("All households: " + allHouseholds.length.toString());
      print("All households: " + allHouseholds[1].toString());
      print("All households: " + allHouseholds[1].name);

      household = fsService.checkHouseholdCredentials(name, password, allHouseholds);

      print("Household joined: " + household.toString());

      if (household != null) {
        AuthService authService = AuthService();

        household.users.add(authService.getCurentUser()!.email);
        fsService.joinHousehold(household.id, household.users);

        Navigator.of(context).pushReplacementNamed(AccountScreen.routeName);
      }

      else {
        print("Error somewhere");
      }
    }
  }

  // Future<void> getAllHouseholds() async {
  //   QuerySnapshot querySnapshot = await FirebaseFirestore.instance.collection("households").get();
  //
  //   final allData = querySnapshot.docs.map((doc) => doc.data()).toList();
  //
  //   //final allData = querySnapshot.docs.map<Household>((doc) => Household.fromMap(doc.data(), doc.id)).toList();
  //
  //   allHouseholds = allData;
  // }

  // getAllHouseholds() {
  //   final allData = FirebaseFirestore.instance.collection("households").snapshots()
  //       .map((snapshot) => snapshot.docs
  //       .map<Household>((doc) => Household.fromMap(doc.data(), doc.id))
  //       .toList());
  //
  //   allHouseholds = allData as List<Household>;
  // }

  // getAllHouseholds() {
  //   FirebaseFirestore.instance.collection("households").get().then((snapshot) => {
  //     snapshot.docs.forEach((doc) => {
  //       print(doc.data()),
  //       allHouseholds.add(doc.data())
  //     })
  //   });
  // }

  // @override
  // void initState() {
  //   super.initState();
  //
  //   getAllHouseholds();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: StreamBuilder<List<Household>>(
        stream: fsService.getAllHousehold(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          else {
            return Form(
              key: form,
              child: Container(
                  margin: EdgeInsets.only(top: 110),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      color: Color(0xFF8FC1FF)),
                  child: Column(
                    children: [
                      spacing_widget_10(),
                      ClosingBeforeLogin(),
                      Center(
                        child: Image.asset("images/painting_logo.PNG"),
                      ),
                      spacing_widget_10(),
                      Container(
                        padding: EdgeInsets.only(right: 50, left: 50),
                        child: TextFormField(
                          controller: nameController,
                          keyboardType: TextInputType.name,
                          validator: (value) {
                            if (value == null)
                              return "Please provide household name.";
                            else
                              return null;
                          },
                          onSaved: (value) {
                            name = value;
                          },
                          decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: "Name of household",
                              suffixIcon: nameController.text.isEmpty
                                  ? Container(
                                width: 0,
                              )
                                  : IconButton(
                                icon: Icon(Icons.close),
                                onPressed: () => nameController.clear(),
                              )),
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
                          onPressed: () => join(snapshot.data),
                          child: Text("Enter", style:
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
      ),
    );
  }
}
