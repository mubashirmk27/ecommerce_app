import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';
import '../about/models/sitecard_modelapi.dart';

class SiteCardService {
   final AuthService _auth = AuthService();
  static final Dio _dio = Dio(
    BaseOptions(
    connectTimeout: const Duration(seconds: 10),  // connection timeout
    receiveTimeout: const Duration(seconds: 10),  // response wait timeout
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<List<SiteCard>> fetchSiteCards() async {
  try {
   
    final response = await _auth.getWithToken(
      '$BASE_URL/Administration/site-cards',
    
    );

    if (response.statusCode == 200 && response.data is List) {
      final List<dynamic> data = response.data;
      return data.map((item) => SiteCard.fromJson(item)).toList();
    } else {
      throw Exception('Unexpected response format: ${response.data}');
    }
  }  catch (e) {
  print(' Error fetching site cards: $e');
  return [];   
}

  }
}
