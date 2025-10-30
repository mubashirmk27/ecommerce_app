import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/flair%20view%20apimodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class FlairviewapiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static Future<List<FlairModel>> fetchFlairview(String token) async {
    try {
      final response = await _dio.get(
        '/General/flairs',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200 && response.data is List) {
        print("✅ Flair data loaded successfully");
        final List<dynamic> data = response.data;
        return data.map((item) => FlairModel.fromJson(item)).toList();
      } else {
        print('⚠️ Unexpected response format or status: ${response.statusCode}');
        return [];
      }

    } on DioException catch (e) {
      // 🔹 Handle all Dio-specific errors cleanly
      switch (e.type) {
        case DioExceptionType.connectionError:
          print('🚫 Network error: Could not reach server. Check Wi-Fi or IP.');
          break;
        case DioExceptionType.connectionTimeout:
          print('⏳ Connection timed out while fetching flair data.');
          break;
        case DioExceptionType.receiveTimeout:
          print('⏳ Server took too long to respond.');
          break;
        case DioExceptionType.badResponse:
          print('⚠️ Bad server response: ${e.response?.statusCode}');
          break;
        default:
          print('❌ Dio Error: ${e.message}');
      }

      // Return empty list to avoid app crash
      return [];

    } catch (e) {
      // 🔹 Handle non-Dio errors
      print('❌ Unknown error fetching flair data: $e');
      return [];
    }
  }
}
