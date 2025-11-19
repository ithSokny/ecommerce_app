import 'package:ecommerce_app/views/login-page/login-page.dart';
import 'package:ecommerce_app/views/main-page/main-page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  static const String routeName = "/splash";

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
  }

  void didChangeDependencies() {
    checkToken();
    super.didChangeDependencies();
  }

  Future<void> checkToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString('token');

    Future.delayed(const Duration(seconds: 3), () {
      if (token == null) {
        Navigator.pushReplacementNamed(context, LoginPage.routeName);
      } else {
        Navigator.pushReplacementNamed(context, MainPage.routeName);
        //  prefs.remove('token');
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/img/logo.png', height: 100, width: 100),
            const SizedBox(height: 20),
            const Text("Welcome to Home Page", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
