import 'package:dio/dio.dart';

import 'package:flutter_ecommerce_app/about/models/socialmedia_model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class SocialMediaService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

static Future<List<SocialMediaIcon>> fetchsocilmedia(String token) async {
  try {
    final response = await _dio.get(
      '/General/social-media',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    if (response.statusCode == 200) {
      dynamic body = response.data;

      // Case 1: API returns raw list
      if (body is List) {
        return body.map((item) => SocialMediaIcon.fromJson(item)).toList();
      }

      // Case 2: API wraps list inside "data"
      if (body is Map && body['data'] is List) {
        final List<dynamic> data = body['data'];
        return data.map((item) => SocialMediaIcon.fromJson(item)).toList();
      }

      throw Exception('❌ Unexpected format: $body');
    } else {
      throw Exception(
          '❌ Failed to fetch social media links. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('❌ Error fetching social media links: $e');
    rethrow;
  }
}
}