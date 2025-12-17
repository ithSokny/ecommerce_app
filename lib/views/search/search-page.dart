import 'dart:convert';
import 'dart:math';

import 'package:ecommerce_app/model/model-product.dart';
import 'package:ecommerce_app/services/product-service.dart';
import 'package:ecommerce_app/views/detail/product-detail.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  static const String routeName = "/search";

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _productService = ProductService();
  List<ProductModel> _listProduct = [];
  List<ProductModel> _filteredProduct = [];

  TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    fetchProductService();

    // Add listener to search text field
    _searchCtrl.addListener(_searchProduct);

    super.initState();
  }

  void fetchProductService() async {
    var listProduct = await _productService.fetchProductService();
    setState(() {
      _listProduct = listProduct;
      _filteredProduct = listProduct; // default
    });
  }

  void _searchProduct() {
    String query = _searchCtrl.text.toLowerCase().trim();

    setState(() {
      _filteredProduct = _listProduct
          .where((p) => p.title.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 50),
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: "Search Product...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Product Grid
          Expanded(
            child: _buildProductList(context, _filteredProduct),
          ),
        ],
      ),
    );
  }

  _buildProductList(BuildContext context, List<ProductModel> listProduct) {
    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.8,
      ),
      itemCount: listProduct.length,
      itemBuilder: (context, index) {
        return _buildProductItem(context, listProduct[index]);
      },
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
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                product.image,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 2),

            Row(
              children: List.generate(
                5,
                (index) =>
                    Icon(Icons.star_border, size: 18, color: Colors.orange),
              ),
            ),

            SizedBox(height: 2),
            Text(
              product.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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
