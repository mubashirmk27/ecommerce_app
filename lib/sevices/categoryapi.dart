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

  // 1. Get ALL product groups (for homepage)
  static Future<List<CategoryModel>> getProductGroups() async {
    try {
      print(' Fetching product groups from /Home/product-groups');
      
      final response = await _dio.get(
        'Home/product-groups',
        options: _token != null
            ? Options(headers: {'Authorization': 'Bearer $_token'})
            : null,
      );

      if (response.statusCode == 200) {
        print('Got product groups response');
        return _parseCategoriesFromResponse(response.data);
      } else {
        print(' Failed to get product groups: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print(' Error getting product groups: $e');
      return [];
    }
  }

  // 2. Get products for a specific product group
  static Future<List<CategoryModel>> getProductsByGroupId(int id) async {
    print('Getting products for product group ID: $id');
    
    try {
      // Try the correct endpoint: /Home/product-groups/$id
      final response = await _dio.get(
        'Home/product-groups/$id',
          // 'Home/product-groups',
        options: _token != null
            ? Options(headers: {'Authorization': 'Bearer $_token'})
            : null,
      );

      if (response.statusCode == 200) {
        print('Got products for group $id');
        return _parseProductsFromResponse(response.data);
      } else {
        print(' Failed to get products: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print(' Error getting products by group: $e');
      return [];
    }
  }

  // Parse categories from response
  static List<CategoryModel> _parseCategoriesFromResponse(dynamic responseData) {
    List<dynamic> items = [];
    
    if (responseData is List) {
      items = responseData;
    } 
    else if (responseData is Map) {
      if (responseData.containsKey('data') && responseData['data'] is List) {
        items = responseData['data'];
      }
      else if (responseData.containsKey('categories') && responseData['categories'] is List) {
        items = responseData['categories'];
      }
      else if (responseData.containsKey('product_groups') && responseData['product_groups'] is List) {
        items = responseData['product_groups'];
      }
    }
    
    return items.map((item) => CategoryModel.fromJson(item)).toList();
  }

  // Parse products from response
  static List<CategoryModel> _parseProductsFromResponse(dynamic responseData) {
    List<dynamic> items = [];
    
    if (responseData is List) {
      items = responseData;
    } 
    else if (responseData is Map) {
      if (responseData.containsKey('data') && responseData['data'] is List) {
        items = responseData['data'];
      }
      else if (responseData.containsKey('products') && responseData['products'] is List) {
        items = responseData['products'];
      }
      else if (responseData.containsKey('items') && responseData['items'] is List) {
        items = responseData['items'];
      }
      // If response itself contains products array
      else if (responseData.containsKey('products') && responseData['products'] is List) {
        items = responseData['products'];
      }
    }
    
    return items.map((item) => CategoryModel.fromJson(item)).toList();
  }

  // Old methods - remove these or keep for backward compatibility
  static Future<List<CategoryModel>> fetchBooks() => getProductsByGroupId(1);
  static Future<List<CategoryModel>> fetchHandcraft() => getProductsByGroupId(2);
  static Future<List<CategoryModel>> fetchKidswear() => getProductsByGroupId(3);
  static Future<List<CategoryModel>> fetchKidsAccessories() => getProductsByGroupId(4);
  static Future<List<CategoryModel>> fetchFoodProducts() => getProductsByGroupId(6);
  static Future<List<CategoryModel>> fetchBeuty() => getProductsByGroupId(7);
  static Future<List<CategoryModel>> fetchSuppliments() => getProductsByGroupId(8);
}