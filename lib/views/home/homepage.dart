import 'dart:convert';
import 'dart:math';

import 'package:ecommerce_app/model/model-product.dart';
import 'package:ecommerce_app/services/product-service.dart';
import 'package:ecommerce_app/views/detail/product-detail.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  static const String routeName = "/home";

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _productService = ProductService();
  List<ProductModel> _listProduct = [];
  @override
  void initState() {
    fetchProductService();
    super.initState();
  }

  void fetchProductService() async {
    var listProduct = await _productService.fetchProductService();
    setState(() {
      _listProduct = listProduct;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          _buildBanner(),
          _buildTitle("Shop by Category"),
          _buildCategory(), 
          _buildTitle("Drink"),
          _buildProductList(context, _listProduct),
          _buildTitle("Pizza"),
          _buildProductList(context, _listProduct),
        ],
      ),
    );
  }

  _buildBanner() {
    return Container(
      height: 200,
      margin: EdgeInsets.symmetric(horizontal: 10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: Image.asset("assets/img/img_1.png", fit: BoxFit.cover),
    );
  }

  _buildTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            "See More",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  var listCategory = [
    {"title": "fresh juice", "image": "juice.png"},
    {"title": "Drink", "image": "drink.png"},
    {"title": "Pizza", "image": "Pizza.png"},
    {"title": "fresh juice", "image": "juice.png"},
    {"title": "Drink", "image": "drink.png"},
    {"title": "Pizza", "image": "Pizza.png"},
  ];

  _buildCategory() {
    return Container(
      height: 90,
      margin: EdgeInsets.symmetric(horizontal: 15),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: listCategory.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: const Color.fromARGB(255, 161, 99, 99),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(31, 7, 160, 2),
                        blurRadius: 5,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    "assets/img/category/${listCategory[index]["image"]}",
                    height: 60,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  listCategory[index]["title"]!,
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

   _buildProductList(BuildContext context, List<ProductModel> listProduct) {
    return Container(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: listProduct.length,
        itemBuilder: (context, index) {
          return _buildProductItem(context, listProduct[index]);
        },
      ),
    );
  }

  Widget _buildProductItem(BuildContext context, ProductModel product) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          ProductDetail.routeName,
          arguments: {"id": product.id},
        );
      },
      child: Container(
        padding: EdgeInsets.all(5),
        height: 200,
        width: 150,
        margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                product.image,
                height: 115,
                width: double.infinity,
              ),
            ),
            SizedBox(height: 2),
            // Star ratings (example: always 5 empty stars for now)
            Row(
              children: List.generate(
                5,
                (index) =>
                    Icon(Icons.star_border, size: 18, color: Colors.orange),
              ),
            ),

            SizedBox(height: 2),
            Text(
              maxLines: 1,
              "${product.title}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${product.price}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.orange,
                  ),
                ),
                Icon(Icons.shopping_cart, size: 18, color: Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
