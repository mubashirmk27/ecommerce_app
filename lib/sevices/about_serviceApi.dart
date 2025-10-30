import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/about%20_service%20model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';


class AboutServiceApi {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<List<AboutService>> fetchAboutServices() async {
    try {
      final response = await _dio.get('/Home/abouts');
      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((item) => AboutService.fromJson(item)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } catch (e) {
      print('Error fetching about services: $e');
      rethrow;
    }
  }
}
