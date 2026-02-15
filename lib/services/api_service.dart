import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mini_catalog_app/models/product_model.dart';

class ApiService {
  static const baseUrl = 'https://www.wantapi.com/products.php';

  Future<ProductModel> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    //RESTapi'lerde status code 200'den farklı birşeye eşitse error fırlat
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return ProductModel.fromJson(data);
    } else {
      throw Exception("Api'ye erişimde hata yaşandı.");
    }
  }
}
