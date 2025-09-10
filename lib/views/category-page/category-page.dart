import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  static const String routeName = "/category"; // ✅ static const

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Category Page")),
    );
  }
}
