import 'package:flutter/material.dart';
import 'package:kitchen_control/main.dart';
import 'package:kitchen_control/services/auth_service.dart';
import 'package:kitchen_control/widgets/closing/closing_before_login.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';

class ForgetPasswordScreen extends StatefulWidget {
  static String routeName = "/forgetPassword";

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {

  var emailController = TextEditingController();

  String? email;
  var form = GlobalKey<FormState>();

  reset() {
    bool isValid = form.currentState!.validate();

    if (isValid) {
      form.currentState!.save();

      AuthService authService = AuthService();

      return authService.forgotPassword(email).then((value) {
        FocusScope.of(context).unfocus();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Please check your email for to reset your password!'),));
        Navigator.of(context).pushReplacementNamed(MainScreen.routeName);
      }).catchError((error) {
        FocusScope.of(context).unfocus();
        String message = error.toString();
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
                spacing_widget_20(),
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
                spacing_widget_20(),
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
                    onPressed: () => reset(),
                    child: Text("Reset password", style:
                    TextStyle(
                        fontSize: 18
                    ),
                    ),
                  ),
                ),
                spacing_widget_20(),
                spacing_widget_20(),
                spacing_widget_20(),
                Divider(
                  thickness: 10,
                  color: Colors.black,
                ),
                spacing_widget_20(),
              ],
            )),
      ),
    );
  }
}
