import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/categorymodelapi.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class EcommerceServices {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 25),
    ),
  );

  static String? _token;

  static void setToken(String token) {
    _token = token;
    _dio.options.headers = {
      ..._dio.options.headers,
      'Authorization': 'Bearer $token',
    };
  }

  // Generic fetch method for all categories
  static Future<List<CategoryModel>> _fetchCategory(String categoryName) async {
    try {
      final response = await _dio.get(
       'Home/product-groups',
        options: _token != null
            ? Options(headers: {'Authorization': 'Bearer $_token'})
            : null,
      );

      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((e) => CategoryModel.fromJson(e)).toList();
      } else {
        print('⚠️ Unexpected response: ${response.statusCode}');
        return [];
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Network connection failed. Check Wi-Fi or server.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print('⏳ Connection timed out.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('⏳ Server took too long to respond.');
      } else if (e.type == DioExceptionType.badResponse) {
        print('⚠️ Bad response from server: ${e.response?.statusCode}');
      } else {
        print('❌ Dio error: ${e.message}');
      }
      return [];
    } catch (e) {
      print('❌ Unknown error fetching categories: $e');
      return [];
    }
  }

  // Public methods for each category
  static Future<List<CategoryModel>> fetchBooks() => _fetchCategory('/Home/product-groups');
  static Future<List<CategoryModel>> fetchHandcraft() => _fetchCategory('/Home/product-groups');
  static Future<List<CategoryModel>> fetchKidswear() => _fetchCategory('/Home/product-groups');
  static Future<List<CategoryModel>> fetchKidsAccessories() => _fetchCategory('/Home/product-groups');
  static Future<List<CategoryModel>> fetchAccessories() => _fetchCategory('/Home/product-groups');
  static Future<List<CategoryModel>> fetchFoodProducts() => _fetchCategory('/Home/product-groups');
  static Future<List<CategoryModel>> fetchBeuty() => _fetchCategory('/Home/product-groups');
  static Future<List<CategoryModel>> fetchSuppliments() => _fetchCategory('/Home/product-groups');
}
