// services/search_service.dart

import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/search_model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class SearchService {
  final Dio _dio = Dio();
  final AuthService _auth = AuthService();

  SearchService() {
    _dio.options = BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: Duration(seconds: 15),
      receiveTimeout: Duration(seconds: 15),
    );
    print('SearchService initialized with base URL: $BASE_URL');

  }


  // services/search_service.dart - update getSearchHints method
Future<List<SearchHint>> getSearchHints(String query) async {
  print('🔍 [SearchService] Searching for: "$query"');
  try {
    if (query.isEmpty || query.length < 1) {
      print(' [SearchService] Query too short');
      return []; 
    }
    
    print('[SearchService] Making API request to /Home/products/search-hint');
    print('[SearchService] Full URL: ${_dio.options.baseUrl}/Home/products/search-hint?hint=$query');

    final response = await _dio.get(
      '/Home/products/search-hint',
      queryParameters: {'hint': query},
    );
    
    print(' [SearchService] Response status: ${response.statusCode}');
    
    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      print(' [SearchService] Received ${data.length} items');
      
      // Check if response is valid
      if (data.isEmpty) {
        print(' [SearchService] API returned empty array');
        print(' Try searching with these words: wings, fire, anne, frank, truth, freedom');
      } else {
        print(' [SearchService] Success! Showing results');
        // Print first few results for debugging
        for (int i = 0; i < min(data.length, 3); i++) {
          print('   ${i+1}. ${data[i]['name']}');
        }
      }
      
      return data.map((json) => SearchHint.fromJson(json)).toList();
    } else {
      print('Search API Error: ${response.statusCode}');
      print('🔍 [SearchService] Searching for: "$query"');
print('[SearchService] Response status: ${response.statusCode}');

      return [];
    }
  } on DioException catch (e) {
    print('Search DioError: ${e.message}');
    print('Request URL: ${e.requestOptions.uri}');
    return [];
  } catch (e) {
    print('Unexpected Search Error: $e');
    return [];
  }
}
  /// Search products with pagination
  Future<SearchResult> searchProducts({
    required String query,
    int page = 1,
    int limit =0,
    String? category,
    String? sortBy,
  }) async {
    try {
      final Map<String, dynamic> params = {
        'q': query,
        'page': page,
        'limit': limit,
      };

      if (category != null && category.isNotEmpty) {
        params['category'] = category;
      }

      if (sortBy != null && sortBy.isNotEmpty) {
        params['sort_by'] = sortBy;
      }

      final response = await _dio.get(
        '/Home/products/search', // Adjust endpoint as per your API
        queryParameters: params,
      );

      if (response.statusCode == 200) {
        return SearchResult.fromJson(response.data);
      } else {
        throw Exception('Failed to search products: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }
}

/// Search result model with pagination
class SearchResult {
  final List<SearchHint> results;
  final int total;
  final int page;
  final int totalPages;
  final bool hasNext;

  SearchResult({
    required this.results,
    required this.total,
    required this.page,
    required this.totalPages,
    required this.hasNext,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    final List<dynamic> items = json['results'] ?? json['data'] ?? [];
    
    return SearchResult(
      results: items.map((item) => SearchHint.fromJson(item)).toList(),
      total: json['total'] ?? items.length,
      page: json['page'] ?? 1,
      totalPages: json['total_pages'] ?? 1,
      hasNext: json['has_next'] ?? (json['page'] ?? 1) < (json['total_pages'] ?? 1),
    );
  }
}