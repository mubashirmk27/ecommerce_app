import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/compproductmodel.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';


class ComboproductService {
  final AuthService _auth = AuthService();
  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      baseUrl: BASE_URL,
      headers: {'Content-Type': 'application/json'},
    ),
  );

   Future<List<ComboDetail>> fetchComboproduct() async {
    try {
      final response = await _auth.getWithToken(
        '$BASE_URL/Product/combos', 
      
      );

      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((item) => ComboDetail.fromJson(item)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } catch (e) {
      print(' Error fetching trending tags: $e');
        return []; 
    }
  }
}
