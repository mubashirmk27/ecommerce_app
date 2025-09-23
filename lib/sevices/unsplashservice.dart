import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/unsplashmodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';

class SlideService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

 Future<List<SlideModel>> fetchSlides(String token) async {
  try {
    final response = await _dio.get(
      '/General/slides',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    print('🔵 API Response Status: ${response.statusCode}');
    
    if (response.statusCode == 200 && response.data is List) {
      final List<dynamic> data = response.data;
      
      print('🔵 Response data type: ${data.runtimeType}');
      print('🔵 First item type: ${data.isNotEmpty ? data[0].runtimeType : "empty"}');

      // Safe mapping with validation
      final List<SlideModel> slides = [];
      
      for (var i = 0; i < data.length; i++) {
        try {
          final item = data[i];
          
          // Check if item is a Map before converting
          if (item is Map<String, dynamic>) {
            slides.add(SlideModel.fromJson(item));
          } else {
            print('⚠️ Item $i is not a Map: $item');
          }
        } catch (e) {
          print('❌ Error parsing slide $i: $e');
          print('❌ Problematic data: ${data[i]}');
        }
      }
      
      return slides;
    } else {
      throw Exception('Unexpected response format');
    }
  } catch (e) {
    print('❌ Error fetching slides: $e');
    rethrow;
  }
}
}