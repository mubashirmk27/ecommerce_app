import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import '../about/models/sitecard_modelapi.dart';

class SiteCardService {
  static final Dio _dio = Dio(
    BaseOptions(
    connectTimeout: const Duration(seconds: 10),  // connection timeout
    receiveTimeout: const Duration(seconds: 10),  // response wait timeout
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

 static Future<List<SiteCardModel>> fetchGroups(String token) async {
  try {
    print("🔑 Fetching site cards with token: $token");

    final response = await _dio.get(
      '/Administration/site-cards',
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',  // try 'Token $token' if backend expects it
        },
      ),
    );

    if (response.statusCode == 200 && response.data is List) {
      final List<dynamic> data = response.data;
      return data.map((item) => SiteCardModel.fromJson(item)).toList();
    } else {
      throw Exception('Unexpected response format: ${response.data}');
    }
  }  catch (e) {
  print('❌ Error fetching site cards: $e');
  return [];   
}

  }
}
