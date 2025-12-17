import 'dart:io';

import 'package:ecommerce_app/views/category-page/category-page.dart';
import 'package:ecommerce_app/views/favorite/favorite-page.dart';
import 'package:ecommerce_app/views/home/homepage.dart';
import 'package:ecommerce_app/views/login-page/login-page.dart';
import 'package:ecommerce_app/views/profile-page/profile-page.dart';
import 'package:ecommerce_app/views/search/search-page.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  static const String routeName = "/main"; // ✅ static const

  @override
  State<MainPage> createState() => _MainPageState();
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = 
          (X509Certificate cert, String host, int port) => true;
  }
}

class _MainPageState extends State<MainPage> {
  int index = 0;
  final pages = [HomePage(), SearchPage(), FavoritePage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: index == 0 ? Drawer() : null,
      appBar: index == 0
          ? AppBar(
              actions: [
                Icon(Icons.search),
                SizedBox(width: 10),
                InkWell(
                  child: Icon(Icons.notifications),
                  onTap: () {
                    Navigator.of(context).pushNamed(LoginPage.routeName);
                  },
                ),
                SizedBox(width: 10),
              ],
            )
          : null,
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.green,
        showUnselectedLabels: true,
        currentIndex: index,
        onTap: (int value) {
          setState(() {
            index = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
