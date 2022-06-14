import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_100.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class SetTimerScreen extends StatelessWidget {
  static String routeName = "/setTimer";
  var form = GlobalKey<FormState>();

  int? hours;
  int? minutes;
  int? seconds;

  StartTimer() {
    bool isValid = form.currentState!.validate();

    if (isValid) {
      form.currentState!.save();
      print(hours.toString() + " " + minutes.toString() + " " + seconds.toString());
    }
    else {
      print("Somethin is wrong");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Set Timer"),
      ),
      resizeToAvoidBottomInset: false,
      body: Form(
        key: form,
        child: Column(
          children: [
            spacing_widget_20(),
            Center(
              child: Icon(
                Icons.settings,
                color: Color(0xFF4169E1),
                size: 150,
              ),
            ),
            spacing_widget_100(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                ),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "hh",
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (int.parse(value!) > 24)
                        return "Hours cannot be more than 24";
                      else if (int.parse(value) < 0)
                        return "Hours cannot be less than 0";
                      else
                        return null;
                    },
                    onSaved: (value) { hours = int.parse(value!); },
                  ),
                ),
                Text(" : "),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "mm",
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (int.parse(value!) > 60)
                        return "Minutes cannot be more than 60";
                      else if (int.parse(value) < 0)
                        return "Minutes cannot be below 0";
                    },
                    onSaved: (value) { minutes = int.parse(value!); },
                  ),
                ),
                Text(" : "),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "ss",
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (int.parse(value!) > 60)
                        return "Seconds cannot be more than 60";
                      else if (int.parse(value) < 0)
                        return "Seconds cannot be below 0";
                    },
                    onSaved: (value) { seconds = int.parse(value!); },
                  ),
                ),
                ButtonTheme(
                  height: 200,
                  minWidth: 100,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      minimumSize: Size(120, 40),
                      primary: Color(0xFFCD7F32),
                      onPrimary: Colors.black,
                    ),
                    onPressed: () {
                      StartTimer();
                    },
                    child: Text("Start Timer", style:
                    TextStyle(
                        fontSize: 18
                    ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
