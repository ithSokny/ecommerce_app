import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
  static const String routeName = "/favorite"; // ✅ static const

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Favorite Page")),
    );
  }
}
