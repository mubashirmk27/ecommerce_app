import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/blogapimodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class BlogviewapiServices {
   final AuthService _auth = AuthService();
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  /// Fetch Blogs safely with DioException handling
   Future<List<Blog>> fetchBlogs() async {
    try {
      final response = await _auth.getWithToken(
        '$BASE_URL/Home/blogs',
   
      );

      if (response.statusCode == 200 && response.data is List) {
        print(' Blogs loaded successfully');
        return (response.data as List)
            .map((item) => Blog.fromJson(item))
            .toList();
      } else {
        print(' Unexpected response format or status: ${response.statusCode}');
        return [];
      }

    } on DioException catch (e) {
      // 🔹 Handle all Dio-related exceptions gracefully
      switch (e.type) {
        case DioExceptionType.connectionError:
          print('🚫 Network unreachable. Check Wi-Fi or server IP.');
          break;
        case DioExceptionType.connectionTimeout:
          print(' Connection timed out while fetching blogs.');
          break;
        case DioExceptionType.receiveTimeout:
          print(' Server took too long to respond.');
          break;
        case DioExceptionType.badResponse:
          print(' Bad response from server: ${e.response?.statusCode}');
          break;
        default:
          print(' Dio Error: ${e.message}');
      }

      // Prevent app crash — return empty list
      return [];

    } catch (e) {
      // 🔹 Handle any other type of unknown error
      print(' Unknown error while fetching blogs: $e');
      return [];
    }
  }
}
