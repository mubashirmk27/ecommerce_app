import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/site_feedback model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class SiteFeedbackService {
  // 🔹 Setup Dio instance
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 25),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // 🔹 Fetch site feedback list
  static Future<List<SiteFeedback>> fetchSiteFeedbacks(String token) async {
    try {
      final response = await _dio.get(
        '/General/site-feedbacks',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      if (response.statusCode == 200 && response.data is List) {
        print("✅ Site feedbacks loaded successfully");
        final List<dynamic> data = response.data;
        return data.map((item) => SiteFeedback.fromJson(item)).toList();
      } else {
        print('⚠️ Unexpected response format or status: ${response.statusCode}');
        return [];
      }

    } on DioException catch (e) {
      // 🔸 Handle all Dio-specific exceptions
      switch (e.type) {
        case DioExceptionType.connectionError:
          print('🚫 Connection error: Unable to reach server. Check network/Wi-Fi.');
          break;
        case DioExceptionType.connectionTimeout:
          print('⏳ Connection timeout while fetching site feedback.');
          break;
        case DioExceptionType.receiveTimeout:
          print('⏳ Server took too long to respond.');
          break;
        case DioExceptionType.badResponse:
          print('⚠️ Bad response from server: ${e.response?.statusCode}');
          print('Response data: ${e.response?.data}');
          break;
        case DioExceptionType.cancel:
          print('❌ Request to fetch site feedback was cancelled.');
          break;
        default:
          print('❌ Unknown Dio error: ${e.message}');
      }

      // Return empty list instead of crashing
      return [];

    } catch (e) {
      // 🔸 Handle unexpected non-Dio errors
      print('❌ Unknown error fetching site feedbacks: $e');
      return [];
    }
  }
}
