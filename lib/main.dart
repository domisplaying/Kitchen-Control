import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/login_screen.dart';
import 'package:kitchen_control/screens/signup_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacingWidget10.dart';
import 'package:kitchen_control/widgets/spacing/spacingWidget100.dart';
import 'package:kitchen_control/widgets/spacing/spacingWidget20.dart';
import 'package:kitchen_control/widgets/spacing/spacingWidget50.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Color(0xFF9FE2BF)
      ),
      home: MainScreen(),
      routes: {
        LoginScreen.routeName: (_) {
          return LoginScreen();
        },
        SignupScreen.routeName: (_) {
          return SignupScreen();
        }
      },
    );
  }
}

class MainScreen extends StatelessWidget {
  static String routeName = "/";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          spacingWidget100(),
          Center(
            child: Text("Kitchen Control",
              style: TextStyle(
                  fontSize: 40,
                  color: Color(0xFFCD7F32)
              ),
            ),
          ),
          spacingWidget50(),
          spacingWidget10(),
          Center(
            child: Image.asset('images/kitchen_control_logo.PNG'),
          ),
          spacingWidget20(),
          Align(
            alignment: Alignment.centerRight,
            child: ButtonTheme(
              height: 200,
              minWidth: 100,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(200, 60),
                  primary: Color(0xFFCD7F32),
                  onPrimary: Colors.black
                ),
                onPressed: () => Navigator.of(context).pushReplacementNamed(LoginScreen.routeName),
                child: Text("Log in",
                  style: TextStyle(
                    fontSize: 25
                  ),
                )),
            )
          ),
          spacingWidget20(),
          Align(
            alignment: Alignment.centerRight,
            child: ButtonTheme(
              height: 200,
              minWidth: 100,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(200, 60),
                    primary: Color(0xFFCD7F32),
                    onPrimary: Colors.black
                ),
                onPressed: () => Navigator.of(context).pushReplacementNamed(SignupScreen.routeName),
                child: Text("Sign up",
                  style: TextStyle(
                    fontSize: 25
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
