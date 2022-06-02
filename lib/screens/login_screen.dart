import 'package:flutter/material.dart';
import 'package:kitchen_control/main.dart';
import 'package:kitchen_control/widgets/spacing/spacingWidget10.dart';

import '../widgets/closing/closing_before_login.dart';

class LoginScreen extends StatelessWidget {
  static String routeName ="/login";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 120, bottom: 120),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          color: Color(0xFF8FC1FF)
        ),
        child: Column(
          children: [
            spacingWidget10(),
            ClosingBeforeLogin(),
            Center(
              child: Image.asset("images/painting_logo.PNG"),
            )
          ],
        )
      ),
    );
  }
}
