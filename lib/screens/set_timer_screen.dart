import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kitchen_control/services/notifications.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class SetTimerScreen extends StatefulWidget {
  static String routeName = "/setTimer";

  @override
  State<SetTimerScreen> createState() => _SetTimerScreenState();
}

class _SetTimerScreenState extends State<SetTimerScreen> {
  var form = GlobalKey<FormState>();

  int? hours;
  int? minutes;
  int? seconds;

  int? hoursDisplayed;
  int? minutesDisplayed;
  int? secondsDisplayed;
  String timeDisplayed = "";

  Timer? countdownTimer;
  bool countingdown = false;
  int length = 0;

  startTimer() {
    bool isValid = form.currentState!.validate();

    if (isValid) {
      form.currentState!.save();
      countingdown = true;
      print(hours.toString() + " " + minutes.toString() + " " + seconds.toString());
      length = hours! * 3600 + minutes! * 60 + seconds!;

      const oneSec = const Duration(seconds: 1);
      if (countdownTimer != null) { //if the button is clicked again, reset the timer and the countdown
        countdownTimer!.cancel();
        length = hours! * 3600 + minutes! * 60 + seconds!;
      }
      countdownTimer = new Timer.periodic(
          oneSec,
          (Timer timer) {
            if (length == 0) {
              print("Does it work");
              print("Does it really work");
              setState(() {
                countingdown = false;
                timer.cancel();
                NotificationService.showNotification(
                    title: "Timer has stopped",
                    body: "Turn it off",
                    payload: "Please work"
                );
              });
            } else {
              setState(() {
                length = length - 1;
                hoursDisplayed = (length/3600).toInt();
                minutesDisplayed = ((length - (hoursDisplayed! * 3600))/60).toInt();
                secondsDisplayed = (length%60);
                timeDisplayed = hoursDisplayed.toString().padLeft(2, "0") + ":"
                + minutesDisplayed.toString().padLeft(2, "0") + ":"
                + secondsDisplayed.toString().padLeft(2, "0");
              });
            }
          });
    }
    else {
      print("Somethin is wrong");
    }
  }

  resetTimer() {
    setState(() {
      countingdown = false;
      countdownTimer!.cancel();
    });
  }

  @override
  void dispose() {
    countdownTimer!.cancel();
    countingdown = false;
    super.dispose();
  }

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
            spacing_widget_50(),
            Offstage(
              offstage: countingdown, //if its counting down make it disappear
              child: Row(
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
                        startTimer();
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

            ),
            Offstage(
              offstage: !countingdown,
              child: Column(
                  children: [
                    Text("$timeDisplayed",
                      style: TextStyle(fontSize: 18),
                    ),
                    spacing_widget_20(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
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
                              resetTimer();
                            },
                            child: Text("Reset", style:
                            TextStyle(
                                fontSize: 18
                            ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
              )
            ),
          ],
        )
        ,
      ),
    );
  }
}
