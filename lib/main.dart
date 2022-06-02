import 'package:flutter/material.dart';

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
    );
  }
}

class MainScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 100,
          ),
          Center(
            child: Text("Kitchen Control",
              style: TextStyle(
                  fontSize: 40,
                  color: Color(0xFFCD7F32)
              ),
            ),
          ),
          SizedBox(
              height: 60,
              child: Text("Testing"),
          ),
          Center(
            child: Image.asset('images/kitchen_control_logo.PNG'),
          ),
          SizedBox(
            height: 20,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: ButtonTheme(
              height: 200,
              minWidth: 100,
              child: ElevatedButton(
                  onPressed: () {print("Logged in");},
                  child: Text("Log in")),
            )
          ),
          SizedBox(
            height: 20,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: ButtonTheme(
              height: 200,
              minWidth: 100,
              child: ElevatedButton(
                onPressed: () {print("Sign up");},
                child: Text("Sign up"),
              ),
            ),
          )
        ],
      ),
    );
  }
}
