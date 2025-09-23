// wishlist_service.dart
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';

class WishlistService {
  final Dio _dio = Dio();

  // ✅ Add to wishlist - FIXED URL
Future<bool> addToWishlist(String token, int productId) async {
  try {
    final response = await _dio.post(
      '$BASE_URL/Product/wishlists',
      data: {
        'product': productId,
        'user': 16  
      },
      options: Options(headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      }),
    );
    return response.statusCode == 201;
  } catch (e) {
    return false;
  }
}
  // ✅ Remove from wishlist - FIXED URL
  Future<bool> removeFromWishlist(String token, int wishlistItemId) async {
    try {
      final url = '$BASE_URL/Product/wishlists/$wishlistItemId'; // Added trailing slash and api prefix
      print('🛑 DEBUG: Remove from wishlist URL: $url');
      
      final response = await _dio.delete(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      print('✅ Response (${response.statusCode}): ${response.data}');
      return response.statusCode == 204;
    } on DioException catch (e) {
      print('❌ Error removing from wishlist: ${e.response?.data}');
      return false;
    }
  }

  // ✅ Get user's wishlist - FIXED URL
  Future<List<Wishlist>> getWishlist(String token) async {
    try {
      final url = '$BASE_URL/Product/wishlists';
      print('🛑 DEBUG: Get wishlist URL: $url');
      
      final response = await _dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      print('✅ Response (${response.statusCode}): ${response.data}');

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Wishlist.fromJson(json)).toList();
      }
      return [];
    } on DioException catch (e) {
      print('❌ Error fetching wishlist: ${e.response?.data}');
      return [];
    }
  }
}