import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/account_screen.dart';
import 'package:kitchen_control/screens/general_settings_screen.dart';
import 'package:kitchen_control/screens/set_timer_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class SettingsScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Column(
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
        ListTileTheme(
          iconColor: Color(0xFF4169E1),
          textColor: Colors.black,
          tileColor: Color(0xFFCD7F32),
          style: ListTileStyle.list,
          dense: true,
          child: Card(
            shape: RoundedRectangleBorder(
              side: BorderSide(
                  color: Colors.black
              ),
            ),
            elevation: 6,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Share data", style: TextStyle(fontSize: 18)),
                onTap: () => Navigator.pushNamed(context, AccountScreen.routeName)
            )
          )
        ),
        ListTileTheme(
            iconColor: Color(0xFF4169E1),
            textColor: Colors.black,
            tileColor: Color(0xFFCD7F32),
            style: ListTileStyle.list,
            dense: true,
            child: Card(
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: Colors.black
                  ),
                ),
                elevation: 6,
                margin: EdgeInsets.all(10),
                child: ListTile(
                  title: Text("General Settings", style: TextStyle(fontSize: 18)),
                  onTap: () => Navigator.pushNamed(context, GeneralSettingsScreen.routeName)
                )
            )
        ),
        ListTileTheme(
            iconColor: Color(0xFF4169E1),
            textColor: Colors.black,
            tileColor: Color(0xFFCD7F32),
            style: ListTileStyle.list,
            dense: true,
            child: Card(
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: Colors.black
                  ),
                ),
                elevation: 6,
                margin: EdgeInsets.all(10),
                child: ListTile(
                  title: Text("Set Timer", style: TextStyle(fontSize: 18)),
                    onTap: () => Navigator.pushNamed(context, SetTimerScreen.routeName)
                )
            )
        )
      ]
    );
  }
}
