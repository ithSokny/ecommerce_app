import 'package:ecommerce_app/model/model-card.dart';
import 'package:ecommerce_app/services/card-service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class CartPage extends StatefulWidget {
  static const routeName = "/cart-page";

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartService _cartService = CartService();
  List<CardModel> carts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchCarts();
  }

  void fetchCarts() async {
    var data = await _cartService.getAllCarts();
    setState(() {
      carts = data;
      loading = false;
    });
  }

  void deleteCart(int id) async {
    bool success = await _cartService.deleteCart(id);

    if (success) {
      setState(() {
        carts.removeWhere((c) => c.id == id);
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Deleted cart #$id")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart List")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.only(left: 8,right: 8),
              itemCount: carts.length,
              itemBuilder: (context, index) {
                final cart = carts[index];
                return Slidable(
                  key: ValueKey(cart.id),
                  endActionPane: ActionPane(
                    extentRatio: 0.22,
                    motion: BehindMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (context) => deleteCart(cart.id),
                        autoClose: true,
                        backgroundColor: Colors.red,  
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        borderRadius: BorderRadius.circular(12),
                  
                        label: 'Delete',
                      ),
                    ],
                  ),
                  child: Card(
             
                    child: ListTile(
                      title: Text("Cart ID: ${cart.id}"),
                      subtitle: Text(
                        "User ID: ${cart.userId}\nDate: ${cart.date.day}-${cart.date.month}-${cart.date.year}",
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
