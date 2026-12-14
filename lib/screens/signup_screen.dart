import 'package:flutter/material.dart';
import 'package:kitchen_control/main.dart';
import 'package:kitchen_control/services/auth_service.dart';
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
  var emailController = TextEditingController();

  bool passwordVisibility = true;

  String? email;
  String password = ""; //has default value
  String confirmPassword = "";

  var form = GlobalKey<FormState>();

  register() {
    bool isValid = form.currentState!.validate();

    if (isValid) {
      form.currentState!.save();

      if (password != confirmPassword) {
        Focus.of(context).unfocus();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password and Confirm Password does not match!')));
      }

      AuthService authService = AuthService();

      return authService.register(email, password).then((value) {
        FocusScope.of(context).unfocus();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('User Registered successfully!'),));
      }).catchError((error) {
        FocusScope.of(context).unfocus();
        String message = error.toString().contains('] ') ? error.toString().split('] ')[1] : 'An error has occurred.';
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message),));
      });
    }
  }

  @override
  void initState() {
    super.initState();

    emailController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Form(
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
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null)
                        return "Please provide an email address.";
                      else if (!value.contains('@'))
                        return "Please provide a valid email address.";
                      else
                        return null;
                    },
                    onSaved: (value) {
                      email = value;
                    },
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
                Container(
                  padding: EdgeInsets.only(right: 50, left: 50),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Confirm Password",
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
                      confirmPassword = value!;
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
                      backgroundColor: Color(0XFF9FE2BF),
                      foregroundColor: Colors.black
                    ),
                    onPressed: () => register(),
                    child: Text("Register", style: 
                    TextStyle(
                      fontSize: 18
                    ),
                    ),
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
