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
      log("Message__${jsonEncode(listProduct)}");
      return listProduct;
    } else {
      log("Error__${response.statusCode}");
      return [];
    }
  }
}

