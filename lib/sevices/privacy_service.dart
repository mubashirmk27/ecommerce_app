import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/privacy_model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class PrivacyServiceApi {
   final AuthService _auth = AuthService();
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  Future<List<PrivacyModel>> fetchPrivacyData() async {
    try {
      final response = await _auth.getWithToken(
        "$BASE_URL/General/policies"
        );

      if (response.statusCode == 200) {
        final data = response.data;

        if (data is List) {
          return data.map((e) => PrivacyModel.fromJson(e)).toList();
        } else {
          throw Exception("Invalid response format — expected a List");
        }
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        print(' No internet or server unreachable.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        print('⏱ Connection timed out.');
      } else if (e.type == DioExceptionType.receiveTimeout) {
        print('⌛ Receive timeout.');
      } else if (e.type == DioExceptionType.badResponse) {
        print(' Bad response: ${e.response?.statusCode}');
      } else {
        print(' Dio error: ${e.message}');
      }
      return [];
    } catch (e) {
      print(' Unknown error while fetching privacy data: $e');
      return [];
    }
  }
}
