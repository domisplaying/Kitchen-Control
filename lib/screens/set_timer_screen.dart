import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_100.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class SetTimerScreen extends StatefulWidget {
  static String routeName = "/setTimer";

  @override
  State<SetTimerScreen> createState() => _SetTimerScreenState();
}

class _SetTimerScreenState extends State<SetTimerScreen> {
  var form = GlobalKey<FormState>();

  int hours = 0;
  int minutes = 0;
  int seconds = 0;
  Duration duration = Duration();
  Timer? timer;

  @override
  void initState() {
    super.initState();

    setState(() {
    });
  }

  void countdown() {
    final decreaseSeconds = -1;
    setState(() {
      final seconds = duration.inSeconds + decreaseSeconds;
      duration = Duration(seconds: seconds);
    });
  }

  void startTimer() {
    bool isValid = form.currentState!.validate();

    if (isValid) {
      timer = Timer.periodic(Duration(hours: hours, minutes: minutes, seconds: seconds),
          (_) => countdown());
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
                    initialValue: hours.toString(),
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
                    initialValue: minutes.toString(),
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
                    initialValue: seconds.toString(),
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
            spacing_widget_20(),
            displayTimer()
          ],
        ),
      ),
    );
  }
  Widget displayTimer() {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final hoursDisplay = twoDigits(duration.inHours);
    final minutesDisplay = twoDigits(duration.inMinutes.remainder(60));
    final secondsDisplay = twoDigits(duration.inSeconds.remainder(60));

    return Center(
      child: Text("$hoursDisplay:$minutesDisplay:$secondsDisplay",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
