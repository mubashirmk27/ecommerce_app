import 'package:dio/dio.dart';
import 'package:flutter_ecommerce_app/about/models/site_feedback model.dart';
import 'package:flutter_ecommerce_app/secrets.dart';
import 'package:flutter_ecommerce_app/sevices/auth_service.dart';

class SiteFeedbackService {
  final AuthService _auth = AuthService();

  // 🔹 Setup Dio instance
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 25),
      headers: {'Content-Type': 'application/json'},
    ),
  );
  Future<List<Sitefeedback>> fetchSiteFeedbacks() async {
     print(" fetchSiteFeedbacks() CALLED!");
  try {
    final response = await _auth.getWithToken('$BASE_URL/Product/feedbacks');
    
    print(" API Response Data: ${response.data}"); 

    if (response.statusCode == 200) {
      final List data = response.data;

      return data.map((item) => Sitefeedback.fromJson(item)).toList();
    } else {
      print(" Unexpected status: ${response.statusCode}");
      return [];
    }
  } catch (e) {
    print(" Error fetching feedbacks: $e");
    return [];
  }
}


  // 🔹 Add new site feedback (POST)
  Future<Sitefeedback?> addToSiteFeedbacks(
    int productId,
    int rating,
    String description,
  ) async {
    try {
      final fdbpayload = {
        "product": productId,
        "rating": rating,
        "description": description,
      };

      final response = await _auth.postWithToken(
        '$BASE_URL/Product/feedbacks',
      fdbpayload,
      );

           if (response.statusCode == 200 || response.statusCode == 201) {
        print("Site feedback added successfully");

        // Response is a single object, not list
        return Sitefeedback.fromJson(response.data);
      } else {
        print(' Unexpected response status: ${response.statusCode}');
        return null;
      }

    } on DioException catch (e) {
      //  Handle all Dio-specific exceptions
      switch (e.type) {
        case DioExceptionType.connectionError:
          print(' Connection error: Unable to reach server. Check network/Wi-Fi.');
          break;

        case DioExceptionType.connectionTimeout:
          print(' Connection timeout while adding site feedback.');
          break;

        case DioExceptionType.receiveTimeout:
          print(' Server took too long to respond.');
          break;

        case DioExceptionType.badResponse:
          print(' Bad response from server: ${e.response?.statusCode}');
          print(' Response data: ${e.response?.data}');
          break;

        case DioExceptionType.cancel:
          print(' Request to add site feedback was cancelled.');
          break;

        default:
          print(' Unknown Dio error: ${e.message}');
      }

      // Return null instead of crashing
      return null;

    } catch (e) {
      //  Handle unexpected non-Dio errors
      print(' Unknown error adding site feedback: $e');
      return null;
    }
  }
}
