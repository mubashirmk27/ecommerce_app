import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class ProductUnitServices {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 25),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // 🔹 Fetch product list
  static Future<List<Product>> fetchProductUnit(String token) async {
    try {
      final response = await _dio.get(
        '/Home/products',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 && response.data is List) {
        print("✅ Products loaded successfully");
        final List<dynamic> data = response.data;
        return data.map((item) => Product.fromJson(item)).toList();
      } else {
        print('⚠️ Unexpected response format or status: ${response.statusCode}');
        return [];
      }

    } on DioException catch (e) {
      // 🔸 Handle Dio errors specifically
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Network connection failed. Check Wi-Fi or server address.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print('⏳ Connection timed out while contacting server.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('⏳ Server took too long to respond.');
      } else if (e.type == DioExceptionType.badResponse) {
        print('⚠️ Bad response from server: ${e.response?.statusCode}');
      } else {
        print('❌ Dio error: ${e.message}');
      }

      return []; // Return empty list to prevent app crash

    } catch (e) {
      // 🔸 Handle any non-Dio errors
      print('❌ Unknown error while fetching products: $e');
      return [];
    }
  }

  // 🔹 Fetch single product details
  static Future<Product?> fetchProductDetail(String token, int productId) async {
    try {
      final response = await _dio.get(
        '/Home/products/$productId',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        print("✅ Product detail fetched successfully");
        return Product.fromJson(response.data);
      } else {
        print('⚠️ Failed to load product details. Status: ${response.statusCode}');
        return null;
      }

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Cannot connect to server for product detail.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print('⏳ Connection timeout fetching product detail.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('⏳ Server took too long for product detail.');
      } else if (e.type == DioExceptionType.badResponse) {
        print('⚠️ Bad response fetching product detail: ${e.response?.statusCode}');
      } else {
        print('❌ Dio error while fetching detail: ${e.message}');
      }
      return null;

    } catch (e) {
      print('❌ Unknown error while fetching product detail: $e');
      return null;
    }
  }
}
