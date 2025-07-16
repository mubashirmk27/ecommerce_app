// services/slide_service.dart

import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/services%20carousal.dart/unsplashmodel.dart';

class SlideService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.45:8000',
      headers: {
        'Company-ID': 'gAAAAABoY4FeyaAfNHDPEs1rzwWJWjHvDpsaEpZOwDWCi0P3yIMiGwA5fy4h8gZ7YTg2Eh_YzP5WfEIEENSGvUVsrX-WOx9GJA==',
      },
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static Future<List<SlideModel>> fetchSlides() async {
    try {
      final response = await _dio.get('/General/slides/');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => SlideModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load slides');
      }
    } catch (e) {
      print('❌ Dio error: $e');
      throw Exception('Error: $e');
    }
  }
}
