import 'package:dio/dio.dart';

import 'package:flutter_ecommerce_app/about/models/videobannermodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';


class VideobannerService {
  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static Future<List< EmbeddedVideo>> fetchVideobanner(String token) async {
    try {
      final response = await _dio.get(
        '/General/video-banners', 
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((item) =>  EmbeddedVideo.fromJson(item)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } catch (e) {
      print('❌ Error fetching trending tags: $e');
      rethrow;
    }
  }
}
