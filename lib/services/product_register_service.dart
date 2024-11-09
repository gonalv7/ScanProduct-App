import 'dart:async';
import 'dart:convert';

import '../models/valoration.dart';
import '../utils/constants.dart';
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
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData =
          jsonDecode(prefs.getString('userData')!) as Map<String, dynamic>;

      final Uri uri = Uri.parse('$_apiUrl$_productRegisterUrl');

      final token = userData['token'] as String;
      final userId = userData['uid'] as String;

      final headers = <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
        'uid': userId
      };

      final http.Response response = await http
          .post(
            uri,
            headers: headers,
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
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
            ),
          );

      if (response.statusCode == 201) {
        final product = Product.fromJson(json.decode(response.body));

        return product;
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      rethrow;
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
