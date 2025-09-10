import 'package:flutter/material.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});
  static const String routeName = "/product-detail";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Detail"),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              Icon(Icons.shopping_cart),
              Positioned(
                top: -5,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "1",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        children: [
          Image.asset(
            "assets/img/item/sting.png",
            // fit: BoxFit.cover,
            height: 200,
            width: double.infinity,
          ),
          Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Sting", style: TextStyle(fontSize: 20)),
                    Icon(Icons.favorite_border),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.star_border),
                    Icon(Icons.star_border),
                    Icon(Icons.star_border),
                    Icon(Icons.star_border),
                    Icon(Icons.star_border),
                    SizedBox(width: 5),
                    Text('(4.6)', style: TextStyle(fontSize: 18)),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      '\$ 1.5',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Spacer(),
                    _buildButton(
                      "Add to Cart",
                      const Color.fromARGB(255, 54, 219, 32),
                      Colors.green,
                      Colors.white,
                    ),
                    SizedBox(width: 10),
                    _buildButton(
                      "Buy Now",
                      const Color.fromARGB(255, 54, 219, 32),
                      Colors.white,
                      Colors.green,
                    ),

                    SizedBox(height: 0),
                  ],
                ),
                SizedBox(height: 20),
                Divider(height: 1, color: Colors.black12),
                SizedBox(height: 10),
                Text(
                  "Description",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.justify,
                  "Sting is a carbonated soft drink with a cola flavor, manufactured by PepsiCo which serves as its flagship product. In 2023, Pepsi was the second most valuable soft drink brand worldwide behind Coca-Cola; the two share a long-standing rivalry in what has been called the cola wars.",
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 10),
                _buildTitle("Releated Product"),

              _buildProductList(context),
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
) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      border: Border.all(color: borderColor),
      color: background,
      borderRadius: BorderRadius.circular(5),
    ),
    child: Text(title, style: TextStyle(color: textColor)),
  );
}

_buildTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric( vertical: 10),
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
  var listProduct = [
    {"image": "coca.png", "title": "Coca", "price": "1"},
    {"image": "sting.png", "title": "Sting", "price": "1"},
   {"image": "pepsi.png", "title": "Pepsi", "price": "1"},
    {"image": "sprite.png", "title": "Sprite", "price": "1"},
  ];
  _buildProductList(BuildContext context) {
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

  Widget _buildProductItem(BuildContext context, product) {
    return InkWell(
      onTap:  (){
        Navigator.pushNamed(context, ProductDetail.routeName);
      },
      child: Container(
        padding: EdgeInsets.all(5),
        height: 210,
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
              child: Image.asset(
                "assets/img/item/${product["image"]}",
                height: 120,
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
              "${product["title"]}",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${product["price"]}",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Icon(Icons.shopping_cart, size: 18, color: Colors.grey[700]),
              ],
            ),
          ],
        ),
      ),
    );
  }
