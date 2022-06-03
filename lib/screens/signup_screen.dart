import 'package:flutter/material.dart';
import 'package:kitchen_control/main.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

import '../widgets/closing/closing_before_login.dart';

class SignupScreen extends StatefulWidget {
  static String routeName = "/signup";

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  var usernameController = TextEditingController();
  var emailController = TextEditingController();

  String password = "";

  bool passwordVisibility = true;

  @override
  void initState() {
    super.initState();

    usernameController.addListener(() => setState(() {}));
    emailController.addListener(() => setState(() {}));
  }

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
              ClosingBeforeLogin(),
              Center(
                child: Image.asset("images/painting_logo.PNG"),
              ),
              spacing_widget_10(),
              Container(
                padding: EdgeInsets.only(left: 50, right: 50),
                child: TextField(
                controller: usernameController,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Username",
                    suffixIcon: usernameController.text.isEmpty
                        ? Container(
                            width: 0,
                          )
                        : IconButton(
                            icon: Icon(Icons.close),
                            onPressed: () => usernameController.clear(),
                          )),
                  ),
              ),
              spacing_widget_20(),
              Container(
                padding: EdgeInsets.only(right: 50, left: 50),
                child: TextField(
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
                ),
              ),
              spacing_widget_20(),
              Container(
                padding: EdgeInsets.only(right: 50, left: 50),
                child: TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Email",
                    suffixIcon: emailController.text.isEmpty
                        ? Container(
                            width: 0,
                          )
                        : IconButton(
                            icon: Icon(Icons.close),
                            onPressed: () => emailController.clear(),
                          )),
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
                  onPressed: () => print("Testing"),
                  child: Text("Register", style: 
                  TextStyle(
                    fontSize: 18
                  ),
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
