import 'dart:convert';

import 'package:product_scan/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';

class ProductRegisterService {
  String _productRegisterUrl = '/products';

  Future<Product?> registerProduct(
      String productName,
      String barcode,
      String imageBase64Front,
      String imageBase64Ingredients,
      String imageBase64Nutritional) async {
    print(productName);
    final prefs = await SharedPreferences.getInstance();
    final userData =
        json.decode(prefs.getString('userData')!) as Map<String, dynamic>;
    final http.Response response = await http.post(
      Uri.parse('$apiUrl$_productRegisterUrl'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': '${userData["token"]}',
        'uid': '${userData["uid"]}',
      },
      body: jsonEncode(<String, dynamic>{
        'name': productName,
        'barcode': barcode,
        'main_photo': '$base64Heading$imageBase64Front',
        'second_photo': '$base64Heading$imageBase64Ingredients',
        'third_photo': '$base64Heading$imageBase64Nutritional'
      }),
    );

    print(response.statusCode);
    if (response.statusCode == 201) {
      var product = Product.fromJson(json.decode(response.body));
      return product;
    } else {
      return null;
    }
  }
}
