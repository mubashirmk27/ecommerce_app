// product_group_service.dart
import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class ProductUnitServices {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static Future<List<Product>> fetchproductunit(String token) async {
    try {
      final response = await _dio.get(
        '/Home/products',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        print("✅ Data loaded successfully");
        return data.map((item) => Product.fromJson(item)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } catch (e) {
      print('❌ Error fetching product groups: $e');
      rethrow;
    }
  }

  // Add this method for fetching single product details
  static Future<Product> fetchProductDetail(String token, int productId) async {
    try {
      final response = await _dio.get(
        '/Home/products/$productId',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      if (response.statusCode == 200) {
        return Product.fromJson(response.data);
      } else {
        throw Exception('Failed to load product details');
      }
    } catch (e) {
      print('❌ Error fetching product detail: $e');
      rethrow;
    }
  }
}