import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/create_household_screen.dart';
import 'package:kitchen_control/screens/join_household_screen.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';

class AccountScreen extends StatelessWidget {
  static String routeName = "/account";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Account"),
      ),
      body: Column(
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
                      title: Text("Create a household", style: TextStyle(fontSize: 18)),
                      onTap: () => Navigator.pushNamed(context, CreateHouseholdScreen.routeName)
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
                      title: Text("Join a household", style: TextStyle(fontSize: 18)),
                      onTap: () => Navigator.pushNamed(context, JoinHouseholdScreen.routeName)
                  )
              )
          ),
        ],
      ),
    );
  }
}
