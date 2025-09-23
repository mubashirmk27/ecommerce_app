import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/blogapimodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class BlogviewapiServices {
  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  /// Fetch Blogs
  static Future<List<Blog>> fetchBlogs(String token) async {
    try {
      final response = await _dio.get(
        '/Blog/blogs',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      if (response.statusCode == 200 && response.data is List) {
        return (response.data as List)
            .map((item) => Blog.fromJson(item))
            .toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } catch (e) {
      print('❌ Error fetching blogs: $e');
      rethrow;
    }
  }
}
