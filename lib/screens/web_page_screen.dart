import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebPageScreen extends StatelessWidget {
  static String routeName = "/web";

  @override
  Widget build(BuildContext context) {
    String url = ModalRoute.of(context)?.settings.arguments as String;

    return Scaffold(
      body: SafeArea(
        child: WebView(
          initialUrl: url,
        ),
      ),
    );
  }
}
