import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/account_screen.dart';
import 'package:kitchen_control/screens/add_category_screen.dart';
import 'package:kitchen_control/screens/add_item_screen.dart';
import 'package:kitchen_control/screens/create_household_screen.dart';
import 'package:kitchen_control/screens/edit_category_screen.dart';
import 'package:kitchen_control/screens/edit_household_screen.dart';
import 'package:kitchen_control/screens/edit_item_screen.dart';
import 'package:kitchen_control/screens/forget_password_screen.dart';
import 'package:kitchen_control/screens/general_settings_screen.dart';
import 'package:kitchen_control/screens/item_screen.dart';
import 'package:kitchen_control/screens/join_household_screen.dart';
import 'package:kitchen_control/screens/layout_screen.dart';
import 'package:kitchen_control/screens/login_screen.dart';
import 'package:kitchen_control/screens/recipe_screen.dart';
import 'package:kitchen_control/screens/set_timer_screen.dart';
import 'package:kitchen_control/screens/signup_screen.dart';
import 'package:kitchen_control/screens/web_page_screen.dart';
import 'package:kitchen_control/services/auth_service.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_10.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_100.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_20.dart';
import 'package:kitchen_control/widgets/spacing/spacing_widget_50.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String selectedTheme = "Orange";
  SharedPreferences? prefs;

  MaterialColor themeColor = Colors.orange;

  AuthService authService = AuthService();

  @override
  void initState() {
// TODO: implement initState
    super.initState();
    loadSharedPref();
  }
  void loadSharedPref() async {
    prefs = await SharedPreferences.getInstance();
    if (prefs!.containsKey('selectedTheme'))
      setTheme(prefs!.getString('selectedTheme'));
  }

  void setTheme(themeChosen) {
    print(themeChosen);
    selectedTheme = themeChosen;
    prefs!.setString('selectedTheme', selectedTheme);

    setState(() {
      if (selectedTheme == "Orange")
        themeColor = Colors.orange;
      else if (selectedTheme == "Purple")
        themeColor = Colors.purple;
      else if (selectedTheme == "Pink")
        themeColor = Colors.pink;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Firebase.initializeApp(),
      builder: (ctx, snapshot) => snapshot.connectionState ==
          ConnectionState.waiting ?
          Center(child: CircularProgressIndicator()) :
          StreamBuilder<User?>(
        stream: null,
        builder: (context, snapshot) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primarySwatch: themeColor,
              scaffoldBackgroundColor: Color(0xFF9FE2BF)),
            home: snapshot.connectionState == ConnectionState.waiting ?
            Center(child: CircularProgressIndicator()) :
                snapshot.hasData ? LayoutScreen() : MainScreen(),
            routes: {
              LoginScreen.routeName: (_) {
                return LoginScreen();
              },
              SignupScreen.routeName: (_) {
                return SignupScreen();
              },
              LayoutScreen.routeName: (_) {
                return LayoutScreen();
              },
              AddCategoryScreen.routeName: (_) {
                return AddCategoryScreen();
              },
              EditCategoryScreen.routeName: (_) {
                return EditCategoryScreen();
              },
              ItemScreen.routeName: (_) {
                return ItemScreen();
              },
              AddItemScreen.routeName: (_) {
                return AddItemScreen();
              },
              EditItemScreen.routeName: (_) {
                return EditItemScreen();
              },
              AccountScreen.routeName: (_) {
                return AccountScreen();
              },
              GeneralSettingsScreen.routeName: (_) {
                return GeneralSettingsScreen(setTheme);
              },
              SetTimerScreen.routeName: (_) {
                return SetTimerScreen();
              },
              RecipeScreen.routeName: (_) {
                return RecipeScreen();
              },
              ForgetPasswordScreen.routeName: (_) {
                return ForgetPasswordScreen();
              },
              CreateHouseholdScreen.routeName: (_) {
                return CreateHouseholdScreen();
              },
              JoinHouseholdScreen.routeName: (_) {
                return JoinHouseholdScreen();
              },
              EditHouseholdScreen.routeName: (_) {
                return EditHouseholdScreen();
              },
              WebPageScreen.routeName: (_) {
                return WebPageScreen();
              }
            },
          );
        }
      ),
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
          spacing_widget_100(),
          Center(
            child: Text(
              "Kitchen Control",
              style: TextStyle(fontSize: 40, color: Color(0xFFCD7F32)),
            ),
          ),
          spacing_widget_50(),
          spacing_widget_10(),
          Center(
            child: Image.asset('images/kitchen_control_logo.PNG'),
          ),
          spacing_widget_20(),
          Align(
              alignment: Alignment.centerRight,
              child: ButtonTheme(
                height: 200,
                minWidth: 100,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: Size(200, 60),
                        primary: Color(0xFFCD7F32),
                        onPrimary: Colors.black),
                    onPressed: () => Navigator.of(context)
                        .pushReplacementNamed(LoginScreen.routeName),
                    child: Text(
                      "Log in",
                      style: TextStyle(fontSize: 25),
                    )),
              )),
          spacing_widget_20(),
          Align(
            alignment: Alignment.centerRight,
            child: ButtonTheme(
              height: 200,
              minWidth: 100,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(200, 60),
                    primary: Color(0xFFCD7F32),
                    onPrimary: Colors.black),
                onPressed: () => Navigator.of(context)
                    .pushReplacementNamed(SignupScreen.routeName),
                child: Text(
                  "Sign up",
                  style: TextStyle(fontSize: 25),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
