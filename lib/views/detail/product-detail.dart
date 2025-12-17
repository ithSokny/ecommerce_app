import 'dart:convert';

import 'package:ecommerce_app/model/model-product.dart';
import 'package:ecommerce_app/services/product-service.dart';
import 'package:ecommerce_app/views/card/card-page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductDetail extends StatefulWidget {
  const ProductDetail({super.key});
  static const String routeName = "/product-detail";

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  final ProductService _productService = ProductService();
  int? id;
  ProductModel? _productData;
  int cartCount = 0;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final data = ModalRoute.of(context)?.settings.arguments as Map?;
    if (data != null && data["id"] != null) {
      id = data["id"] as int;
      fetchProductByID(id);
    }
  }

  int qty = 1;

  void addToCart() {
    setState(() {
      cartCount++;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Added to Cart")));
  }

  void fetchProductByID(int? id) async {
    if (id == null) return;
    var product = await _productService.fetchProductByID(id);
    _saveProduct(product as ProductModel);
    _getProduct();
    _productData = product as ProductModel;
    setState(() {});
  }

  _saveProduct(ProductModel p) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('product', json.encode(p));
  }

  _getProduct() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var product = prefs.getString('product');
    if (product != null) {
      setState(() {
        _productData = ProductModel.fromJson(json.decode(product));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text("Product Detail"),
  centerTitle: true

),
      body: _productData == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                Image.network(
                  _productData!.image,
                  height: 200,
                  width: double.infinity,
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              _productData!.title,
                              style: const TextStyle(fontSize: 20),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.favorite_border),
                        ],
                      ),

                      /// Stars
                      Row(
                        children: const [
                          Icon(Icons.star_border),
                          Icon(Icons.star_border),
                          Icon(Icons.star_border),
                          Icon(Icons.star_border),
                          Icon(Icons.star_border),
                          SizedBox(width: 5),
                          Text('(4.6)', style: TextStyle(fontSize: 18)),
                        ],
                      ),

                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            '\$ ${_productData!.price}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              setState(() {
                                if (qty > 1) qty--;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Icon(Icons.remove, size: 18),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "$qty",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 10),
                          InkWell(
                            onTap: () {
                              setState(() {
                                qty++;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.green.shade200,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Icon(Icons.add, size: 18),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                      const Divider(height: 1, color: Colors.black12),
                      const SizedBox(height: 10),

                      /// Description (title)
                      Text(
                        "Description",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),

                      /// Description (text)
                      Text(
                        _productData!.description,
                        textAlign: TextAlign.justify,
                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 15),
                      _buildButton(
                        "Add to Cart",
                        Colors.green,
                        Colors.white,
                        Colors.green,
                        addToCart,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

_buildButton(
  String title,
  Color borderColor,
  Color textColor,
  Color background,
  Function() onTap,
) {
  return InkWell(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        color: background,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        title,
        style: TextStyle(color: textColor, fontSize: 16),
        textAlign: TextAlign.center,
      ),
    ),
  );
}

_buildTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Text(
          "See More",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}
