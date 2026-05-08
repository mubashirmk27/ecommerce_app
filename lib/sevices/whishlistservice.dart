// wishlist_service.dart
import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class WishlistService {
  final AuthService _auth = AuthService();
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 25),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // Add to wishlist
  Future<bool> addToWishlist( int productId,) async {
    try {
       final payload = {
      'product': productId,
       
    };
      final response = await _auth.postWithToken(
        '$BASE_URL/Product/wishlists',
          payload
       
      );
      print('📦 Payload: $payload');
         print("📩 Status: ${response.statusCode}");


      return response.statusCode == 201;

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Network connection failed while adding to wishlist.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print(' Connection timed out while adding to wishlist.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print(' Server took too long to respond while adding to wishlist.');
      } else if (e.type == DioExceptionType.badResponse) {
        print(' Bad response from server: ${e.response?.statusCode}');
      } else {
        print(' Dio error: ${e.message}');
      }
      return false;
    } catch (e) {
      print(' Unknown error while adding to wishlist: $e');
      return false;
    }
  }

  //  Remove from wishlist
  Future<bool> removeFromWishlist( int wishlistItemId) async {
    try {
      
      print("🗑 DELETE → /Product/wishlists/$wishlistItemId");
      final response = await _auth.deleteWithToken(
        '$BASE_URL/Product/wishlists/$wishlistItemId'
        
      );
      
        print("✔ DELETED wishlist $wishlistItemId");

        print("📩 Status: ${response.statusCode}");
      return response.statusCode == 204;

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Network connection failed while removing from wishlist.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print(' Connection timed out while removing from wishlist.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print(' Server took too long to respond while removing from wishlist.');
      } else if (e.type == DioExceptionType.badResponse) {
        print(' Bad response from server: ${e.response?.statusCode}');
      } else {
        print(' Dio error: ${e.message}');
      }
      return false;
    } catch (e ) {
      print(' Unknown error while removing from wishlist: $e');
      return false;
    }
  }

  //  Get user's wishlist
  Future<List<Wishlist>> getWishlist() async {
    try {
      final response = await _auth.getWithToken(
        '$BASE_URL/Product/wishlists',
       
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Wishlist.fromJson(json)).toList();
      }

      return [];

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Network connection failed while fetching wishlist.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print(' Connection timed out while fetching wishlist.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print(' Server took too long to respond while fetching wishlist.');
      } else if (e.type == DioExceptionType.badResponse) {
        print(' Bad response from server: ${e.response?.statusCode}');
      } else {
        print(' Dio error: ${e.message}');
      }
      return [];
    } catch (e) {
      print(' Unknown error while fetching wishlist: $e');
      return [];
    }
  }
}
