import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/unsplashmodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class SlideService {
   final AuthService _auth = AuthService();
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<List<SlideModel>> fetchSlides() async {
    try {
      final response = await _auth.getWithToken("$BASE_URL/Home/slides");
      

      if (response.statusCode == 200 && response.data is List) {
        return (response.data as List)
            .map((e) => SlideModel.fromJson(e))
            .toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } on DioException catch (e) {
      // Handle Dio-specific errors
      if (e.type == DioExceptionType.connectionError) {
        print(' Connection error: Cannot reach server.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print(' Connection timed out.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print(' Server took too long to respond.');
      } else {
        print(' Dio Error: ${e.message}');
      }
      return []; // return empty list instead of crashing app
    } catch (e) {
      // Handle any other type of error
      print(' Unknown error while fetching slides: $e');
      return [];
    }
  }
}
