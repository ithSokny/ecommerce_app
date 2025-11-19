import 'dart:convert';

import 'package:ecommerce_app/model/model-product.dart';
import 'package:ecommerce_app/services/product-service.dart';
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
  void addToCart() {
  setState(() {
    cartCount++;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Added to Cart")),
  );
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
    print(product);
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
        centerTitle: true,
        actions: [
          Stack(
            children: [
              const Icon(Icons.shopping_cart),
              Positioned(
                top: -5,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "$cartCount",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
        ],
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
                          _buildButton(
                            "Add to Cart",
                            const Color.fromARGB(255, 54, 219, 32),
                            Colors.green,
                            Colors.white,
                            () => addToCart(),
                          ),
                          const SizedBox(width: 10),
                          _buildButton(
                            "Buy Now",
                            const Color.fromARGB(255, 54, 219, 32),
                            Colors.white,
                            Colors.green,
                            () => addToCart(),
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

                      const SizedBox(height: 20),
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        color: background,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(title, style: TextStyle(color: textColor)),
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
