import 'dart:async';
import 'dart:convert';

import 'package:product_scan/models/valoration.dart';
import 'package:product_scan/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../app_environment.dart';
import '../models/product.dart';

class ProductRegisterService {
  final String _apiUrl = AppEnvironment.getApiURL();
  final String _productRegisterUrl = '/products';
  final String _valorationsUrl = '/valorations';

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
    final http.Response response = await http
        .post(
          Uri.parse('$_apiUrl$_productRegisterUrl'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer ${userData["token"]}',
            'uid': '${userData["uid"]}',
          },
          body: jsonEncode(
            <String, dynamic>{
              'name': productName,
              'barcode': barcode,
              'main_photo': '$base64Heading$imageBase64Front',
              'second_photo': '$base64Heading$imageBase64Ingredients',
              'third_photo': '$base64Heading$imageBase64Nutritional'
            },
          ),
        )
        .timeout(
          Duration(seconds: 10),
          onTimeout: () => throw TimeoutException(
            'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
          ),
        );

    print(response.statusCode);
    if (response.statusCode == 201) {
      var product = Product.fromJson(json.decode(response.body));
      return product;
    } else {
      return null;
    }
  }

  Future<String?> registerProductValoration(Valoration valoration) async {
    final prefs = await SharedPreferences.getInstance();
    print(valoration.barcode);
    final userData =
        json.decode(prefs.getString('userData')!) as Map<String, dynamic>;
    final establishmentId = prefs.getString('establishmentId');
    final http.Response response = await http.post(
      Uri.parse('$_apiUrl$_valorationsUrl'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer ${userData["token"]}',
        'uid': '${userData["uid"]}',
      },
      body: jsonEncode(<String, dynamic>{
        'product_barcode': valoration.barcode,
        'excess_fat': valoration.excessFat,
        'excess_saturated_fat': valoration.excessSaturatedFat,
        'excess_sodium': valoration.excessSodium,
        'excess_sugar': valoration.excessSugar,
        'on_display': valoration.onDisplay,
        'on_sale': valoration.onSale,
        'comments': valoration.comments,
        'establishment_id': establishmentId,
      }),
    );

    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 201) {
      return "OK";
    } else {
      return null;
    }
  }
}
