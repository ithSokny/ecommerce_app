import 'dart:convert';
import 'dart:developer';

import 'package:ecommerce_app/configs/app-config.dart';
import 'package:ecommerce_app/model/model-product.dart';
import 'package:http/http.dart' as http;

class ProductService {
  Future<List<ProductModel>> fetchProductService() async {
    var url = Uri.https(AppConfig().baseUrl, AppConfig().product);
    var response = await http.get(url);

    if (response.statusCode == 200) {
      List<ProductModel> listProduct = productModelFromJson(response.body);
      return listProduct;
    } else {
      log("Error__${response.statusCode}");
      return [];
    }
  }

  Future<Object> fetchProductByID(int? id) async {
        var url = Uri.https(AppConfig().baseUrl, "${AppConfig().product}/${id}");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      ProductModel product = ProductModel.fromJson(json.decode(response.body));
      return product;
    } else {
      log("Error__${response.statusCode}");
      return [];
    }
  }
}

