import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/categorymodelapi.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class EcommerceServices {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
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


  static Future<List<CategoryModel>> fetchBooks() async {
    try {
      final response = await _dio.get('/Home/product-groups');
      return (response.data as List)
          .map((e) => CategoryModel.fromJson(e)) // ✅ CategoryModel.fromJson
          .toList();
    } catch (e) {
      print('Error fetching books: $e');
      return [];
    }
  }

  static Future<List<CategoryModel>> fetchHandcraft() async {
    final response = await _dio.get('/Home/product-groups');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e)) // ✅ CategoryModel.fromJson
        .toList();
  }


  static Future<List<CategoryModel>> fetchKidswear() async {
    final response = await _dio.get('/Home/product-groups');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }
  static Future<List<CategoryModel>> fetchKidsAccessories() async {
    final response = await _dio.get('/Home/product-groups');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  static Future<List<CategoryModel>> fetchAccessories() async {
    final response = await _dio.get('/Home/product-groups');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  static Future<List<CategoryModel>> fetchFoodProducts() async {
    final response = await _dio.get('/Home/product-groups');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  static Future<List<CategoryModel>> fetchBeuty() async {
    final response = await _dio.get('/Home/product-groups');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  static Future<List<CategoryModel>> fetchsuppliments() async {
    final response = await _dio.get('/Home/product-groups');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }
}