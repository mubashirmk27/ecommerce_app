import 'package:dio/dio.dart';

import 'package:flutter_ecommerce_app/about/models/site_feedback%20model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class SiteFeedbackservice {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 30), 
    receiveTimeout: const Duration(seconds: 30),

      headers: {'Content-Type': 'application/json'},
    ),
  );

  static Future<List<SiteFeedback>> fetchGroups(String token) async {
    try {
      final response = await _dio.get(
        '/Product/batch',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );
      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((item) => SiteFeedback.fromJson(item)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } catch (e) {
      print('❌ Error fetching product groups: $e');
      rethrow;
    }
  }
}
