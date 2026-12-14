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
    super.initState();
    loadSharedPref();
  }

  void loadSharedPref() async {
    prefs = await SharedPreferences.getInstance();
    if (prefs!.containsKey('selectedTheme')) {
      setTheme(prefs!.getString('selectedTheme'));
    }
  }

  void setTheme(themeChosen) {
    selectedTheme = themeChosen;
    prefs?.setString('selectedTheme', selectedTheme);

    setState(() {
      if (selectedTheme == "Orange") {
        themeColor = Colors.orange;
      } else if (selectedTheme == "Purple") {
        themeColor = Colors.purple;
      } else if (selectedTheme == "Pink") {
        themeColor = Colors.pink;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DemoUser?>(
      stream: authService.getAuthUser(),
      builder: (context, snapshot) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: themeColor,
            scaffoldBackgroundColor: Color(0xFF9FE2BF),
          ),
          home: snapshot.connectionState == ConnectionState.waiting
              ? Center(child: CircularProgressIndicator())
              : snapshot.hasData
                  ? LayoutScreen()
                  : MainScreen(),
          routes: {
            LoginScreen.routeName: (_) => LoginScreen(),
            SignupScreen.routeName: (_) => SignupScreen(),
            LayoutScreen.routeName: (_) => LayoutScreen(),
            AddCategoryScreen.routeName: (_) => AddCategoryScreen(),
            EditCategoryScreen.routeName: (_) => EditCategoryScreen(),
            ItemScreen.routeName: (_) => ItemScreen(),
            AddItemScreen.routeName: (_) => AddItemScreen(),
            EditItemScreen.routeName: (_) => EditItemScreen(),
            AccountScreen.routeName: (_) => AccountScreen(),
            GeneralSettingsScreen.routeName: (_) => GeneralSettingsScreen(setTheme),
            SetTimerScreen.routeName: (_) => SetTimerScreen(),
            RecipeScreen.routeName: (_) => RecipeScreen(),
            ForgetPasswordScreen.routeName: (_) => ForgetPasswordScreen(),
            CreateHouseholdScreen.routeName: (_) => CreateHouseholdScreen(),
            JoinHouseholdScreen.routeName: (_) => JoinHouseholdScreen(),
            EditHouseholdScreen.routeName: (_) => EditHouseholdScreen(),
          },
        );
      },
    );
  }
}

class MainScreen extends StatelessWidget {
  static String routeName = "/";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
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
                    backgroundColor: Color(0xFFCD7F32),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () => Navigator.of(context)
                      .pushReplacementNamed(LoginScreen.routeName),
                  child: Text(
                    "Log in",
                    style: TextStyle(fontSize: 25),
                  ),
                ),
              ),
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
                    backgroundColor: Color(0xFFCD7F32),
                    foregroundColor: Colors.black,
                  ),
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
      ),
    );
  }
}
