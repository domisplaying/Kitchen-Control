import 'package:flutter/material.dart';
import 'package:kitchen_control/main.dart';
import 'package:kitchen_control/screens/home_screen.dart';
import 'package:kitchen_control/screens/search_screen.dart';
import 'package:kitchen_control/screens/settings_screen.dart';
import 'package:kitchen_control/services/auth_service.dart';

class LayoutScreen extends StatefulWidget {
  static String routeName = "/layout";

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int selectedIndex = 0;

  final screens = [HomeScreen(), SearchScreen(), SettingsScreen()];
  final titles = ["My Kitchen", "Search Recipes", "Settings"];

  @override
  Widget build(BuildContext context) {
    AuthService authService = AuthService();

    logOut() {
      return authService.logOut().then((value) {
        FocusScope.of(context).unfocus();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Logout successfully!'),));
        Navigator.of(context).pushReplacementNamed(MainScreen.routeName);
        }).catchError((error) {
        FocusScope.of(context).unfocus();
        String message = error.toString();
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
        Text(message),));
      });
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: FittedBox(child: Text(authService.getCurrentUser()!.email!),),
        //title: Text(titles[selectedIndex]),
        actions: [
          IconButton(onPressed: () => logOut(), icon: Icon(Icons.logout))
        ],
      ),
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
