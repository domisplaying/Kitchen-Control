import 'package:flutter/material.dart';
import 'package:kitchen_control/screens/layout_screen.dart';

class ClosingEditCategory extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: CircleAvatar(
        radius: 27,
        backgroundColor: Colors.black,
        child: CircleAvatar(
          radius: 25,
          backgroundColor: Color(0xffFF0000),
          child: Center(
            child: ButtonTheme(
              height: 50,
              minWidth: 50,
              child: IconButton(
                icon: Icon(
                  Icons.close,
                  size: 30,
                ),
                onPressed: () => Navigator.of(context).pushReplacementNamed(LayoutScreen.routeName),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
