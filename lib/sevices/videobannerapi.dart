import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/videobannermodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class VideobannerService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 25),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static Future<List<EmbeddedVideo>> fetchVideobanner(String token) async {
    try {
      final response = await _dio.get(
        '/General/video-banners',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        print('🔍 Video banner raw response: $data');

        if (data is List) {
          // Direct list
          return data.map((e) => EmbeddedVideo.fromJson(e)).toList();
        } else if (data is Map && data['results'] is List) {
          // Wrapped in results
          return (data['results'] as List)
              .map((e) => EmbeddedVideo.fromJson(e))
              .toList();
        } else if (data is Map && data['data'] is List) {
          // Wrapped in data
          return (data['data'] as List)
              .map((e) => EmbeddedVideo.fromJson(e))
              .toList();
        } else {
          print('⚠️ Unexpected format: ${data.runtimeType}');
          return [];
        }
      } else {
        print('⚠️ Status error: ${response.statusCode}');
        return [];
      }

    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print('🚫 No internet or server unreachable.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print('⏱️ Connection timed out.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('📡 Receive timeout.');
      } else if (e.type == DioExceptionType.badResponse) {
        print('🚫 Bad response: ${e.response?.statusCode}');
      } else {
        print('⚠️ Dio error: ${e.message}');
      }
      return [];
    } catch (e) {
      print('❌ Unknown error while fetching video banners: $e');
      return [];
    }
  }
}
