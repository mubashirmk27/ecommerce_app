import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/feuture_product.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';


class FeatureProductService {
  final AuthService _auth = AuthService();

  Future<List<FeatureProduct>> fetchFeatureProducts() async {
  print(" fetchFeatureProducts() called!");

  try {
    print("Sending request to: $BASE_URL/Home/feature-products");

    final response = await _auth.getWithToken(
      '$BASE_URL/Home/feature-products',
    );

    print(" Response received!");
    print(" Status code: ${response.statusCode}");
    print("feature product Raw response: ${response.data}");

    if (response.statusCode == 200) {
      final data = response.data;

      print(" Response type: ${data.runtimeType}");

      if (data is List) {
        print(" Parsing LIST data...");
        return data.map((e) => FeatureProduct.fromJson(e)).toList();
      } 
      else if (data is Map && data['data'] is List) {
        print(" Parsing MAP → data LIST...");
        return (data['data'] as List)
            .map((e) => FeatureProduct.fromJson(e))
            .toList();
      } 
      else if (data is Map && data['results'] is List) {
        print(" Parsing MAP → results LIST...");
        return (data['results'] as List)
            .map((e) => FeatureProduct.fromJson(e))
            .toList();
      } 
      else {
        print(" Unknown data format: ${data.runtimeType}");
        return [];
      }
    }

    print(" Bad status code: ${response.statusCode}");
    return [];

  } on DioException catch (e) {
    print(" DIO ERROR:");
    print(" Message: ${e.message}");
    print(" Response: ${e.response?.data}");
    print(" Status code: ${e.response?.statusCode}");
    return [];

  } catch (e) {
    print(" UNKNOWN ERROR: $e");
    return [];
  }
}

}
