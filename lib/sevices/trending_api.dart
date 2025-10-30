import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/trending_modelapi.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class TrendingTagService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static Future<List<TrendingTag>> fetchTags(String token) async {
  try {
    final response = await _dio.get(
      '/Administration/trending-tags',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    print("📡 URL: ${_dio.options.baseUrl}/Administration/trending-tags");
    print("🧾 Raw trending tag response: ${response.data}");

    if (response.statusCode == 200 && response.data is List) {
      print("✅ Trending tags loaded successfully");
      final List<dynamic> data = response.data;
      return data.map((item) => TrendingTag.fromJson(item)).toList();
    } else {
      print('⚠️ Unexpected response format or status: ${response.statusCode}');
      return [];
    }

  } on DioException catch (e) {
    print('❌ DioException: ${e.type}');
    if (e.response != null) {
      print('⚠️ Status: ${e.response?.statusCode}');
      print('📨 Data: ${e.response?.data}');
    }
    return [];
  } catch (e) {
    print('❌ Unknown error: $e');
    return [];
  }
}
}