import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/model-card.dart';

class CartService {
  final String baseUrl = "https://fakestoreapi.com";

  Future<List<CardModel>> getAllCarts() async {
    final response = await http.get(Uri.parse("$baseUrl/carts"));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => CardModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch carts");
    }
  }

  Future<bool> deleteCart(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/carts/$id"));

    return response.statusCode == 200;
  }
}
