// wishlist_service.dart
import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/about/models/product_model.dart';

class WishlistService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 25),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // ✅ Add to wishlist
  Future<bool> addToWishlist(String token, int productId) async {
    try {
      final response = await _dio.post(
        '/Product/wishlists',
        data: {'product': productId, 
        'user':8,
        }, // replace userId dynamically if needed
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      return response.statusCode == 201;

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Network connection failed while adding to wishlist.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print('⏳ Connection timed out while adding to wishlist.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('⏳ Server took too long to respond while adding to wishlist.');
      } else if (e.type == DioExceptionType.badResponse) {
        print('⚠️ Bad response from server: ${e.response?.statusCode}');
      } else {
        print('❌ Dio error: ${e.message}');
      }
      return false;
    } catch (e) {
      print('❌ Unknown error while adding to wishlist: $e');
      return false;
    }
  }

  // ✅ Remove from wishlist
  Future<bool> removeFromWishlist(String token, int wishlistItemId) async {
    try {
      final response = await _dio.delete(
        '/Product/wishlists/$wishlistItemId',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      return response.statusCode == 204;

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 Network connection failed while removing from wishlist.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print('⏳ Connection timed out while removing from wishlist.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('⏳ Server took too long to respond while removing from wishlist.');
      } else if (e.type == DioExceptionType.badResponse) {
        print('⚠️ Bad response from server: ${e.response?.statusCode}');
      } else {
        print('❌ Dio error: ${e.message}');
      }
      return false;
    } catch (e ) {
      print('❌ Unknown error while removing from wishlist: $e');
      return false;
    }
  }

  // ✅ Get user's wishlist
  Future<List<Wishlist>> getWishlist(String token) async {
    try {
      final response = await _dio.get(
        '/Product/wishlists',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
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
        print('⏳ Connection timed out while fetching wishlist.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('⏳ Server took too long to respond while fetching wishlist.');
      } else if (e.type == DioExceptionType.badResponse) {
        print('⚠️ Bad response from server: ${e.response?.statusCode}');
      } else {
        print('❌ Dio error: ${e.message}');
      }
      return [];
    } catch (e) {
      print('❌ Unknown error while fetching wishlist: $e');
      return [];
    }
  }
}
